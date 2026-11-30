.class final Lcom/google/protobuf/MessageSchema;
.super Ljava/lang/Object;
.source "MessageSchema.java"

# interfaces
.implements Lcom/google/protobuf/Schema;


# annotations
.annotation runtime Lcom/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/protobuf/Schema<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final CHECK_INITIALIZED_BIT:I = 0x400

.field private static final EMPTY_INT_ARRAY:[I

.field private static final ENFORCE_UTF8_MASK:I = 0x20000000

.field private static final FIELD_TYPE_MASK:I = 0xff00000

.field private static final HAS_HAS_BIT:I = 0x1000

.field private static final INTS_PER_FIELD:I = 0x3

.field private static final LEGACY_ENUM_IS_CLOSED_BIT:I = 0x800

.field private static final LEGACY_ENUM_IS_CLOSED_MASK:I = -0x80000000

.field private static final NO_PRESENCE_SENTINEL:I = 0xfffff

.field private static final OFFSET_BITS:I = 0x14

.field private static final OFFSET_MASK:I = 0xfffff

.field static final ONEOF_TYPE_OFFSET:I = 0x33

.field private static final REQUIRED_BIT:I = 0x100

.field private static final REQUIRED_MASK:I = 0x10000000

.field private static final UNSAFE:Lsun/misc/Unsafe;

.field private static final UTF8_CHECK_BIT:I = 0x200


# instance fields
.field private final buffer:[I

.field private final checkInitializedCount:I

.field private final defaultInstance:Lcom/google/protobuf/MessageLite;

.field private final extensionSchema:Lcom/google/protobuf/ExtensionSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/ExtensionSchema<",
            "*>;"
        }
    .end annotation
.end field

.field private final hasExtensions:Z

.field private final intArray:[I

.field private final listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

.field private final lite:Z

.field private final mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

.field private final maxFieldNumber:I

.field private final minFieldNumber:I

.field private final newInstanceSchema:Lcom/google/protobuf/NewInstanceSchema;

.field private final objects:[Ljava/lang/Object;

.field private final oneofFieldPositionsStart:I

.field private final unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "**>;"
        }
    .end annotation
.end field

.field private final useCachedSizeField:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 98
    invoke-static {}, Lcom/google/protobuf/UnsafeUtil;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)V
    .locals 1
    .param p1, "buffer"    # [I
    .param p2, "objects"    # [Ljava/lang/Object;
    .param p3, "minFieldNumber"    # I
    .param p4, "maxFieldNumber"    # I
    .param p5, "defaultInstance"    # Lcom/google/protobuf/MessageLite;
    .param p6, "useCachedSizeField"    # Z
    .param p7, "intArray"    # [I
    .param p8, "checkInitializedCount"    # I
    .param p9, "oneofFieldPositionsStart"    # I
    .param p10, "newInstanceSchema"    # Lcom/google/protobuf/NewInstanceSchema;
    .param p11, "listFieldSchema"    # Lcom/google/protobuf/ListFieldSchema;
    .param p14, "mapFieldSchema"    # Lcom/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "buffer",
            "objects",
            "minFieldNumber",
            "maxFieldNumber",
            "defaultInstance",
            "useCachedSizeField",
            "intArray",
            "checkInitializedCount",
            "oneofFieldPositionsStart",
            "newInstanceSchema",
            "listFieldSchema",
            "unknownFieldSchema",
            "extensionSchema",
            "mapFieldSchema"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[",
            "Ljava/lang/Object;",
            "II",
            "Lcom/google/protobuf/MessageLite;",
            "Z[III",
            "Lcom/google/protobuf/NewInstanceSchema;",
            "Lcom/google/protobuf/ListFieldSchema;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Lcom/google/protobuf/ExtensionSchema<",
            "*>;",
            "Lcom/google/protobuf/MapFieldSchema;",
            ")V"
        }
    .end annotation

    .line 201
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p12, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local p13, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    iput-object p1, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    .line 203
    iput-object p2, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    .line 204
    iput p3, p0, Lcom/google/protobuf/MessageSchema;->minFieldNumber:I

    .line 205
    iput p4, p0, Lcom/google/protobuf/MessageSchema;->maxFieldNumber:I

    .line 207
    instance-of v0, p5, Lcom/google/protobuf/GeneratedMessageLite;

    iput-boolean v0, p0, Lcom/google/protobuf/MessageSchema;->lite:Z

    .line 208
    if-eqz p13, :cond_0

    invoke-virtual {p13, p5}, Lcom/google/protobuf/ExtensionSchema;->hasExtensions(Lcom/google/protobuf/MessageLite;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    .line 209
    iput-boolean p6, p0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    .line 211
    iput-object p7, p0, Lcom/google/protobuf/MessageSchema;->intArray:[I

    .line 212
    iput p8, p0, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    .line 213
    iput p9, p0, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    .line 215
    iput-object p10, p0, Lcom/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/google/protobuf/NewInstanceSchema;

    .line 216
    iput-object p11, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 217
    iput-object p12, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    .line 218
    iput-object p13, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    .line 219
    iput-object p5, p0, Lcom/google/protobuf/MessageSchema;->defaultInstance:Lcom/google/protobuf/MessageLite;

    .line 220
    iput-object p14, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 221
    return-void
.end method

.method private arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 2
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "other",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)Z"
        }
    .end annotation

    .line 4695
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static booleanAt(Ljava/lang/Object;J)Z
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)Z"
        }
    .end annotation

    .line 4670
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v0

    return v0
.end method

.method private static checkMutable(Ljava/lang/Object;)V
    .locals 3
    .param p0, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 4648
    invoke-static {p0}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4651
    return-void

    .line 4649
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Mutating immutable message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private decodeMapEntry([BIILcom/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 15
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p6, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "position",
            "limit",
            "metadata",
            "target",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">([BII",
            "Lcom/google/protobuf/MapEntryLite$Metadata<",
            "TK;TV;>;",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3457
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p4, "metadata":Lcom/google/protobuf/MapEntryLite$Metadata;, "Lcom/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    .local p5, "target":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    move-object/from16 v1, p1

    move-object/from16 v7, p4

    move-object/from16 v6, p6

    move/from16 v0, p2

    invoke-static {v1, v0, v6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3458
    .end local p2    # "position":I
    .local v0, "position":I
    iget v8, v6, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3459
    .local v8, "length":I
    if-ltz v8, :cond_5

    sub-int v2, p3, v0

    if-gt v8, v2, :cond_5

    .line 3462
    add-int v9, v0, v8

    .line 3463
    .local v9, "end":I
    iget-object v2, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 3464
    .local v2, "key":Ljava/lang/Object;, "TK;"
    iget-object v3, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    move-object v10, v2

    move-object v11, v3

    .line 3465
    .end local v2    # "key":Ljava/lang/Object;, "TK;"
    .local v10, "key":Ljava/lang/Object;, "TK;"
    .local v11, "value":Ljava/lang/Object;, "TV;"
    :goto_0
    if-ge v0, v9, :cond_3

    .line 3466
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "position":I
    .local v2, "position":I
    aget-byte v0, v1, v0

    .line 3467
    .local v0, "tag":I
    if-gez v0, :cond_0

    .line 3468
    invoke-static {v0, v1, v2, v6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3469
    iget v0, v6, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    move v12, v0

    goto :goto_1

    .line 3467
    :cond_0
    move v12, v0

    .line 3471
    .end local v0    # "tag":I
    .local v12, "tag":I
    :goto_1
    ushr-int/lit8 v13, v12, 0x3

    .line 3472
    .local v13, "fieldNumber":I
    and-int/lit8 v14, v12, 0x7

    .line 3473
    .local v14, "wireType":I
    packed-switch v13, :pswitch_data_0

    move/from16 v3, p3

    goto :goto_2

    .line 3483
    :pswitch_0
    iget-object v0, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->valueType:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v0}, Lcom/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v0

    if-ne v14, v0, :cond_1

    .line 3484
    iget-object v4, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->valueType:Lcom/google/protobuf/WireFormat$FieldType;

    iget-object v0, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 3490
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 3485
    move-object v0, p0

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/google/protobuf/MessageSchema;->decodeMapEntryValue([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3492
    iget-object v11, v6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3493
    move-object/from16 v1, p1

    move v0, v2

    goto :goto_0

    .line 3483
    :cond_1
    move-object/from16 v1, p1

    move/from16 v3, p3

    goto :goto_2

    .line 3475
    :pswitch_1
    iget-object v0, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->keyType:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v0}, Lcom/google/protobuf/WireFormat$FieldType;->getWireType()I

    move-result v0

    if-ne v14, v0, :cond_2

    .line 3476
    iget-object v4, v7, Lcom/google/protobuf/MapEntryLite$Metadata;->keyType:Lcom/google/protobuf/WireFormat$FieldType;

    .line 3477
    const/4 v5, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/google/protobuf/MessageSchema;->decodeMapEntryValue([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3478
    iget-object v10, v6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3479
    move v0, v2

    goto :goto_0

    .line 3475
    :cond_2
    move-object/from16 v1, p1

    move/from16 v3, p3

    .line 3499
    :goto_2
    invoke-static {v12, v1, v2, v3, v6}, Lcom/google/protobuf/ArrayDecoders;->skipField(I[BIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    .line 3500
    .end local v2    # "position":I
    .end local v12    # "tag":I
    .end local v13    # "fieldNumber":I
    .end local v14    # "wireType":I
    .local v0, "position":I
    goto :goto_0

    .line 3501
    :cond_3
    move/from16 v3, p3

    if-ne v0, v9, :cond_4

    .line 3504
    move-object/from16 v2, p5

    invoke-interface {v2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3505
    return v9

    .line 3502
    :cond_4
    move-object/from16 v2, p5

    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    .line 3459
    .end local v9    # "end":I
    .end local v10    # "key":Ljava/lang/Object;, "TK;"
    .end local v11    # "value":Ljava/lang/Object;, "TV;"
    :cond_5
    move/from16 v3, p3

    move-object/from16 v2, p5

    .line 3460
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    throw v4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private decodeMapEntryValue([BIILcom/google/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 4
    .param p1, "data"    # [B
    .param p2, "position"    # I
    .param p3, "limit"    # I
    .param p4, "fieldType"    # Lcom/google/protobuf/WireFormat$FieldType;
    .param p6, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "position",
            "limit",
            "fieldType",
            "messageType",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lcom/google/protobuf/WireFormat$FieldType;",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3389
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p5, "messageType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lcom/google/protobuf/MessageSchema$1;->$SwitchMap$com$google$protobuf$WireFormat$FieldType:[I

    invoke-virtual {p4}, Lcom/google/protobuf/WireFormat$FieldType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 3443
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "unsupported field type."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3440
    :pswitch_0
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3441
    goto/16 :goto_1

    .line 3436
    :pswitch_1
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3437
    iget-wide v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3438
    goto/16 :goto_1

    .line 3432
    :pswitch_2
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3433
    iget v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3434
    goto/16 :goto_1

    .line 3429
    :pswitch_3
    invoke-static {}, Lcom/google/protobuf/Protobuf;->getInstance()Lcom/google/protobuf/Protobuf;

    move-result-object v0

    invoke-virtual {v0, p5}, Lcom/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/google/protobuf/Schema;

    move-result-object v0

    .line 3428
    invoke-static {v0, p1, p2, p3, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeMessageField(Lcom/google/protobuf/Schema;[BIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3430
    goto :goto_1

    .line 3423
    :pswitch_4
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3424
    iget-wide v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3425
    goto :goto_1

    .line 3418
    :pswitch_5
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3419
    iget v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3420
    goto :goto_1

    .line 3412
    :pswitch_6
    invoke-static {p1, p2}, Lcom/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3413
    add-int/lit8 p2, p2, 0x4

    .line 3414
    goto :goto_1

    .line 3408
    :pswitch_7
    invoke-static {p1, p2}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3409
    add-int/lit8 p2, p2, 0x8

    .line 3410
    goto :goto_1

    .line 3403
    :pswitch_8
    invoke-static {p1, p2}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3404
    add-int/lit8 p2, p2, 0x4

    .line 3405
    goto :goto_1

    .line 3398
    :pswitch_9
    invoke-static {p1, p2}, Lcom/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3399
    add-int/lit8 p2, p2, 0x8

    .line 3400
    goto :goto_1

    .line 3395
    :pswitch_a
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3396
    goto :goto_1

    .line 3391
    :pswitch_b
    invoke-static {p1, p2, p6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result p2

    .line 3392
    iget-wide v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p6, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    .line 3393
    nop

    .line 3445
    :goto_1
    return p2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static doubleAt(Ljava/lang/Object;J)D
    .locals 2
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)D"
        }
    .end annotation

    .line 4654
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v0

    return-wide v0
.end method

.method private equalsAtPosition(Ljava/lang/Object;Ljava/lang/Object;IIJ)Z
    .locals 6
    .param p3, "pos"    # I
    .param p4, "type"    # I
    .param p5, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "other",
            "pos",
            "type",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;IIJ)Z"
        }
    .end annotation

    .line 857
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p4, :pswitch_data_0

    .line 979
    return v1

    .line 974
    :pswitch_0
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 976
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 975
    invoke-static {v2, v3}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    nop

    .line 974
    :goto_0
    return v0

    .line 954
    :pswitch_1
    nop

    .line 955
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 954
    invoke-static {v0, v1}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 951
    :pswitch_2
    nop

    .line 952
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 951
    invoke-static {v0, v1}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 915
    :pswitch_3
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 917
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 916
    invoke-static {v2, v3}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    nop

    .line 915
    :goto_1
    return v0

    .line 912
    :pswitch_4
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 913
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    move v0, v1

    goto :goto_2

    :cond_2
    nop

    .line 912
    :goto_2
    return v0

    .line 909
    :pswitch_5
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 910
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_3

    move v0, v1

    goto :goto_3

    :cond_3
    nop

    .line 909
    :goto_3
    return v0

    .line 906
    :pswitch_6
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 907
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_4

    move v0, v1

    goto :goto_4

    :cond_4
    nop

    .line 906
    :goto_4
    return v0

    .line 903
    :pswitch_7
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 904
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_5

    move v0, v1

    goto :goto_5

    :cond_5
    nop

    .line 903
    :goto_5
    return v0

    .line 900
    :pswitch_8
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 901
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_6

    move v0, v1

    goto :goto_6

    :cond_6
    nop

    .line 900
    :goto_6
    return v0

    .line 897
    :pswitch_9
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 898
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_7

    move v0, v1

    goto :goto_7

    :cond_7
    nop

    .line 897
    :goto_7
    return v0

    .line 893
    :pswitch_a
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 895
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 894
    invoke-static {v2, v3}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move v0, v1

    goto :goto_8

    :cond_8
    nop

    .line 893
    :goto_8
    return v0

    .line 889
    :pswitch_b
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 891
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 890
    invoke-static {v2, v3}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    move v0, v1

    goto :goto_9

    :cond_9
    nop

    .line 889
    :goto_9
    return v0

    .line 885
    :pswitch_c
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 887
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 886
    invoke-static {v2, v3}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    move v0, v1

    goto :goto_a

    :cond_a
    nop

    .line 885
    :goto_a
    return v0

    .line 882
    :pswitch_d
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 883
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v3

    if-ne v2, v3, :cond_b

    move v0, v1

    goto :goto_b

    :cond_b
    nop

    .line 882
    :goto_b
    return v0

    .line 879
    :pswitch_e
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 880
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_c

    move v0, v1

    goto :goto_c

    :cond_c
    nop

    .line 879
    :goto_c
    return v0

    .line 876
    :pswitch_f
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 877
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_d

    move v0, v1

    goto :goto_d

    :cond_d
    nop

    .line 876
    :goto_d
    return v0

    .line 873
    :pswitch_10
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 874
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_e

    move v0, v1

    goto :goto_e

    :cond_e
    nop

    .line 873
    :goto_e
    return v0

    .line 870
    :pswitch_11
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 871
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_f

    move v0, v1

    goto :goto_f

    :cond_f
    nop

    .line 870
    :goto_f
    return v0

    .line 867
    :pswitch_12
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 868
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_10

    move v0, v1

    goto :goto_10

    :cond_10
    nop

    .line 867
    :goto_10
    return v0

    .line 863
    :pswitch_13
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 864
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    .line 865
    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    if-ne v2, v3, :cond_11

    move v0, v1

    goto :goto_11

    :cond_11
    nop

    .line 863
    :goto_11
    return v0

    .line 859
    :pswitch_14
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->arePresentForEquals(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 860
    invoke-static {p1, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    .line 861
    invoke-static {p2, p5, p6}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_12

    move v0, v1

    goto :goto_12

    :cond_12
    nop

    .line 859
    :goto_12
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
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
    .end packed-switch
.end method

.method private filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "pos"    # I
    .param p5, "containerMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "pos",
            "unknownFields",
            "unknownFieldSchema",
            "containerMessage"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "ITUB;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Ljava/lang/Object;",
            ")TUB;"
        }
    .end annotation

    .line 4374
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p3, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p4, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 4375
    .local v2, "fieldNumber":I
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    invoke-static {v0}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    .line 4376
    .local v8, "offset":J
    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    .line 4377
    .local v10, "mapField":Ljava/lang/Object;
    if-nez v10, :cond_0

    .line 4378
    return-object p3

    .line 4380
    :cond_0
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4

    .line 4381
    .local v4, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    if-nez v4, :cond_1

    .line 4382
    return-object p3

    .line 4384
    :cond_1
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v0, v10}, Lcom/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 4386
    .local v3, "mapData":Ljava/util/Map;, "Ljava/util/Map<**>;"
    nop

    .line 4387
    move-object v0, p0

    move v1, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/google/protobuf/MessageSchema;->filterUnknownEnumMap(IILjava/util/Map;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    .line 4395
    return-object p3
.end method

.method private filterUnknownEnumMap(IILjava/util/Map;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "pos"    # I
    .param p2, "number"    # I
    .param p4, "enumVerifier"    # Lcom/google/protobuf/Internal$EnumVerifier;
    .param p7, "containerMessage"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "pos",
            "number",
            "mapData",
            "enumVerifier",
            "unknownFields",
            "unknownFieldSchema",
            "containerMessage"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            "UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Lcom/google/protobuf/Internal$EnumVerifier;",
            "TUB;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Ljava/lang/Object;",
            ")TUB;"
        }
    .end annotation

    .line 4406
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p3, "mapData":Ljava/util/Map;, "Ljava/util/Map<TK;TV;>;"
    .local p5, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local p6, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 4407
    invoke-direct {p0, p1}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$Metadata;

    move-result-object v0

    .line 4408
    .local v0, "metadata":Lcom/google/protobuf/MapEntryLite$Metadata;, "Lcom/google/protobuf/MapEntryLite$Metadata<TK;TV;>;"
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<TK;TV;>;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 4409
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 4410
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {p4, v3}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 4411
    if-nez p5, :cond_0

    .line 4412
    invoke-virtual {p6, p7}, Lcom/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    .line 4414
    :cond_0
    nop

    .line 4415
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/google/protobuf/MapEntryLite;->computeSerializedSize(Lcom/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 4416
    .local v3, "entrySize":I
    invoke-static {v3}, Lcom/google/protobuf/ByteString;->newCodedBuilder(I)Lcom/google/protobuf/ByteString$CodedBuilder;

    move-result-object v4

    .line 4417
    .local v4, "codedBuilder":Lcom/google/protobuf/ByteString$CodedBuilder;
    invoke-virtual {v4}, Lcom/google/protobuf/ByteString$CodedBuilder;->getCodedOutput()Lcom/google/protobuf/CodedOutputStream;

    move-result-object v5

    .line 4419
    .local v5, "codedOutput":Lcom/google/protobuf/CodedOutputStream;
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v0, v6, v7}, Lcom/google/protobuf/MapEntryLite;->writeTo(Lcom/google/protobuf/CodedOutputStream;Lcom/google/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4423
    nop

    .line 4424
    invoke-virtual {v4}, Lcom/google/protobuf/ByteString$CodedBuilder;->build()Lcom/google/protobuf/ByteString;

    move-result-object v6

    invoke-virtual {p6, p5, p2, v6}, Lcom/google/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILcom/google/protobuf/ByteString;)V

    .line 4425
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 4420
    :catch_0
    move-exception v6

    .line 4422
    .local v6, "e":Ljava/io/IOException;
    new-instance v7, Ljava/lang/RuntimeException;

    invoke-direct {v7, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v7

    .line 4427
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    .end local v3    # "entrySize":I
    .end local v4    # "codedBuilder":Lcom/google/protobuf/ByteString$CodedBuilder;
    .end local v5    # "codedOutput":Lcom/google/protobuf/CodedOutputStream;
    .end local v6    # "e":Ljava/io/IOException;
    :cond_1
    :goto_1
    goto :goto_0

    .line 4428
    .end local v1    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<TK;TV;>;>;"
    :cond_2
    return-object p5
.end method

.method private static floatAt(Ljava/lang/Object;J)F
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)F"
        }
    .end annotation

    .line 4658
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v0

    return v0
.end method

.method private getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 3870
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 v1, p1, 0x3

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method private getMapFieldDefaultEntry(I)Ljava/lang/Object;
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 3866
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    div-int/lit8 v1, p1, 0x3

    mul-int/lit8 v1, v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method

.method private getMessageFieldSchema(I)Lcom/google/protobuf/Schema;
    .locals 5
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 3855
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    div-int/lit8 v0, p1, 0x3

    mul-int/lit8 v0, v0, 0x2

    .line 3856
    .local v0, "index":I
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aget-object v1, v1, v0

    check-cast v1, Lcom/google/protobuf/Schema;

    .line 3857
    .local v1, "schema":Lcom/google/protobuf/Schema;
    if-eqz v1, :cond_0

    .line 3858
    return-object v1

    .line 3860
    :cond_0
    invoke-static {}, Lcom/google/protobuf/Protobuf;->getInstance()Lcom/google/protobuf/Protobuf;

    move-result-object v2

    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    add-int/lit8 v4, v0, 0x1

    aget-object v3, v3, v4

    check-cast v3, Ljava/lang/Class;

    invoke-virtual {v2, v3}, Lcom/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/google/protobuf/Schema;

    move-result-object v1

    .line 3861
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->objects:[Ljava/lang/Object;

    aput-object v1, v2, v0

    .line 3862
    return-object v1
.end method

.method static getMutableUnknownFields(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
    .locals 2
    .param p0, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 3372
    move-object v0, p0

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite;

    iget-object v0, v0, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    .line 3373
    .local v0, "unknownFields":Lcom/google/protobuf/UnknownFieldSetLite;
    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 3374
    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    .line 3375
    move-object v1, p0

    check-cast v1, Lcom/google/protobuf/GeneratedMessageLite;

    iput-object v0, v1, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    .line 3377
    :cond_0
    return-object v0
.end method

.method private getUnknownFieldsSerializedSize(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "schema",
            "message"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;TT;)I"
        }
    .end annotation

    .line 2015
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "schema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, p2}, Lcom/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 2016
    .local v0, "unknowns":Ljava/lang/Object;, "TUT;"
    invoke-virtual {p1, v0}, Lcom/google/protobuf/UnknownFieldSchema;->getSerializedSize(Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method private static intAt(Ljava/lang/Object;J)I
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    .line 4662
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v0

    return v0
.end method

.method private static isEnforceUtf8(I)Z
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

    .line 4620
    const/high16 v0, 0x20000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isFieldPresent(Ljava/lang/Object;I)Z
    .locals 13
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)Z"
        }
    .end annotation

    .line 4708
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4709
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    .line 4710
    .local v1, "presenceFieldOffset":J
    const-wide/32 v3, 0xfffff

    cmp-long v3, v1, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_11

    .line 4711
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 4712
    .local v3, "typeAndOffset":I
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 4713
    .local v6, "offset":J
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v8

    const-wide/16 v9, 0x0

    packed-switch v8, :pswitch_data_0

    .line 4758
    invoke-direct {p0}, Lcom/google/protobuf/MessageSchema;->throwIllegalArgumentException()Z

    move-result v4

    return v4

    .line 4756
    :pswitch_0
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_0

    move v4, v5

    :cond_0
    return v4

    .line 4754
    :pswitch_1
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_1

    move v4, v5

    :cond_1
    return v4

    .line 4752
    :pswitch_2
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_2

    move v4, v5

    :cond_2
    return v4

    .line 4750
    :pswitch_3
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_3

    move v4, v5

    :cond_3
    return v4

    .line 4748
    :pswitch_4
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_4

    move v4, v5

    :cond_4
    return v4

    .line 4746
    :pswitch_5
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_5

    move v4, v5

    :cond_5
    return v4

    .line 4744
    :pswitch_6
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_6

    move v4, v5

    :cond_6
    return v4

    .line 4742
    :pswitch_7
    sget-object v4, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v4, v8}, Lcom/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v5

    return v4

    .line 4740
    :pswitch_8
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_7

    move v4, v5

    :cond_7
    return v4

    .line 4731
    :pswitch_9
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 4732
    .local v4, "value":Ljava/lang/Object;
    instance-of v8, v4, Ljava/lang/String;

    if-eqz v8, :cond_8

    .line 4733
    move-object v8, v4

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    xor-int/2addr v5, v8

    return v5

    .line 4734
    :cond_8
    instance-of v8, v4, Lcom/google/protobuf/ByteString;

    if-eqz v8, :cond_9

    .line 4735
    sget-object v8, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    invoke-virtual {v8, v4}, Lcom/google/protobuf/ByteString;->equals(Ljava/lang/Object;)Z

    move-result v8

    xor-int/2addr v5, v8

    return v5

    .line 4737
    :cond_9
    invoke-direct {p0}, Lcom/google/protobuf/MessageSchema;->throwIllegalArgumentException()Z

    move-result v5

    return v5

    .line 4729
    .end local v4    # "value":Ljava/lang/Object;
    :pswitch_a
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v4

    return v4

    .line 4727
    :pswitch_b
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_a

    move v4, v5

    :cond_a
    return v4

    .line 4725
    :pswitch_c
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_b

    move v4, v5

    :cond_b
    return v4

    .line 4723
    :pswitch_d
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    if-eqz v8, :cond_c

    move v4, v5

    :cond_c
    return v4

    .line 4721
    :pswitch_e
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_d

    move v4, v5

    :cond_d
    return v4

    .line 4719
    :pswitch_f
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_e

    move v4, v5

    :cond_e
    return v4

    .line 4717
    :pswitch_10
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    if-eqz v8, :cond_f

    move v4, v5

    :cond_f
    return v4

    .line 4715
    :pswitch_11
    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v11

    cmp-long v8, v11, v9

    if-eqz v8, :cond_10

    move v4, v5

    :cond_10
    return v4

    .line 4761
    .end local v3    # "typeAndOffset":I
    .end local v6    # "offset":J
    :cond_11
    ushr-int/lit8 v3, v0, 0x14

    shl-int v3, v5, v3

    .line 4762
    .local v3, "presenceMask":I
    invoke-static {p1, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v6

    and-int/2addr v6, v3

    if-eqz v6, :cond_12

    move v4, v5

    :cond_12
    return v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isFieldPresent(Ljava/lang/Object;IIII)Z
    .locals 1
    .param p2, "pos"    # I
    .param p3, "presenceFieldOffset"    # I
    .param p4, "presenceField"    # I
    .param p5, "presenceMask"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "pos",
            "presenceFieldOffset",
            "presenceField",
            "presenceMask"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;IIII)Z"
        }
    .end annotation

    .line 4700
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const v0, 0xfffff

    if-ne p3, v0, :cond_0

    .line 4701
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    return v0

    .line 4703
    :cond_0
    and-int v0, p4, p5

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isInitialized(Ljava/lang/Object;ILcom/google/protobuf/Schema;)Z
    .locals 2
    .param p0, "message"    # Ljava/lang/Object;
    .param p1, "typeAndOffset"    # I
    .param p2, "schema"    # Lcom/google/protobuf/Schema;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "schema"
        }
    .end annotation

    .line 4501
    invoke-static {p1}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 4502
    .local v0, "nested":Ljava/lang/Object;
    invoke-interface {p2, v0}, Lcom/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private static isLegacyEnumIsClosed(I)Z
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

    .line 4624
    const/high16 v0, -0x80000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isListInitialized(Ljava/lang/Object;II)Z
    .locals 6
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<N:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "II)Z"
        }
    .end annotation

    .line 4506
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 4507
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<TN;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 4508
    return v2

    .line 4511
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v1

    .line 4512
    .local v1, "schema":Lcom/google/protobuf/Schema;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 4513
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 4514
    .local v4, "nested":Ljava/lang/Object;, "TN;"
    invoke-interface {v1, v4}, Lcom/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 4515
    const/4 v2, 0x0

    return v2

    .line 4512
    .end local v4    # "nested":Ljava/lang/Object;, "TN;"
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 4518
    .end local v3    # "i":I
    :cond_2
    return v2
.end method

.method private isMapInitialized(Ljava/lang/Object;II)Z
    .locals 9
    .param p2, "typeAndOffset"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)Z"
        }
    .end annotation

    .line 4522
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 4523
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<**>;"
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 4524
    return v2

    .line 4526
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    .line 4527
    .local v1, "mapDefaultEntry":Ljava/lang/Object;
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v1}, Lcom/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$Metadata;

    move-result-object v3

    .line 4528
    .local v3, "metadata":Lcom/google/protobuf/MapEntryLite$Metadata;, "Lcom/google/protobuf/MapEntryLite$Metadata<**>;"
    iget-object v4, v3, Lcom/google/protobuf/MapEntryLite$Metadata;->valueType:Lcom/google/protobuf/WireFormat$FieldType;

    invoke-virtual {v4}, Lcom/google/protobuf/WireFormat$FieldType;->getJavaType()Lcom/google/protobuf/WireFormat$JavaType;

    move-result-object v4

    sget-object v5, Lcom/google/protobuf/WireFormat$JavaType;->MESSAGE:Lcom/google/protobuf/WireFormat$JavaType;

    if-eq v4, v5, :cond_1

    .line 4529
    return v2

    .line 4532
    :cond_1
    const/4 v4, 0x0

    .line 4533
    .local v4, "schema":Lcom/google/protobuf/Schema;
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 4534
    .local v6, "nested":Ljava/lang/Object;
    if-nez v4, :cond_2

    .line 4535
    invoke-static {}, Lcom/google/protobuf/Protobuf;->getInstance()Lcom/google/protobuf/Protobuf;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/google/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/google/protobuf/Schema;

    move-result-object v4

    .line 4537
    :cond_2
    invoke-interface {v4, v6}, Lcom/google/protobuf/Schema;->isInitialized(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    .line 4538
    const/4 v2, 0x0

    return v2

    .line 4540
    .end local v6    # "nested":Ljava/lang/Object;
    :cond_3
    goto :goto_0

    .line 4541
    :cond_4
    return v2
.end method

.method private static isMutable(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "message"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 4632
    if-nez p0, :cond_0

    .line 4633
    const/4 v0, 0x0

    return v0

    .line 4638
    :cond_0
    instance-of v0, p0, Lcom/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_1

    .line 4639
    move-object v0, p0

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->isMutable()Z

    move-result v0

    return v0

    .line 4644
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 4
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "other",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)Z"
        }
    .end annotation

    .line 4785
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    .line 4786
    .local v0, "presenceFieldOffset":J
    invoke-static {p1, v0, v1}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v2

    .line 4787
    invoke-static {p2, v0, v1}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v3

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 4786
    :goto_0
    return v2
.end method

.method private isOneofPresent(Ljava/lang/Object;II)Z
    .locals 3
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "fieldNumber",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)Z"
        }
    .end annotation

    .line 4780
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4781
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    invoke-static {p1, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v1

    if-ne v1, p2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static isRequired(I)Z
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

    .line 4616
    const/high16 v0, 0x10000000

    and-int/2addr v0, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static longAt(Ljava/lang/Object;J)J
    .locals 2
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    .line 4666
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private mergeFromHelper(Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/google/protobuf/Reader;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .locals 17
    .param p4, "reader"    # Lcom/google/protobuf/Reader;
    .param p5, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "unknownFieldSchema",
            "extensionSchema",
            "message",
            "reader",
            "extensionRegistry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            "ET::",
            "Lcom/google/protobuf/FieldSet$FieldDescriptorLite<",
            "TET;>;>(",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;",
            "Lcom/google/protobuf/ExtensionSchema<",
            "TET;>;TT;",
            "Lcom/google/protobuf/Reader;",
            "Lcom/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2916
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<TET;>;"
    .local p3, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v1, p0

    move-object/from16 v7, p5

    const/4 v0, 0x0

    .line 2917
    .local v0, "unknownFields":Ljava/lang/Object;, "TUB;"
    const/4 v2, 0x0

    move-object v5, v0

    move-object v8, v2

    .line 2920
    .end local v0    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v5, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v8, "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<TET;>;"
    :goto_0
    :try_start_0
    invoke-interface/range {p4 .. p4}, Lcom/google/protobuf/Reader;->getFieldNumber()I

    move-result v2

    move v9, v2

    .line 2921
    .local v9, "number":I
    invoke-direct {v1, v9}, Lcom/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    move v10, v3

    .line 2922
    .local v10, "pos":I
    const/4 v11, 0x0

    if-gez v10, :cond_b

    .line 2923
    const v0, 0x7fffffff

    if-ne v9, v0, :cond_2

    .line 3357
    iget v0, v1, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .local v4, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_1
    iget v2, v1, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v0, v2, :cond_0

    .line 3358
    iget-object v2, v1, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v2, v0

    .line 3359
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    move-object/from16 v2, p3

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    move-object v12, v1

    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object v12, v1

    .line 3362
    .end local v0    # "i":I
    if-eqz v4, :cond_1

    .line 3363
    invoke-virtual {v6, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2924
    :cond_1
    return-void

    .line 2928
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_2
    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object v12, v1

    :try_start_1
    iget-boolean v0, v12, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-nez v0, :cond_3

    .line 2929
    const/4 v0, 0x0

    move-object/from16 v1, p2

    move-object v4, v0

    goto :goto_2

    .line 2930
    :cond_3
    iget-object v0, v12, Lcom/google/protobuf/MessageSchema;->defaultInstance:Lcom/google/protobuf/MessageLite;

    move-object/from16 v1, p2

    invoke-virtual {v1, v7, v0, v9}, Lcom/google/protobuf/ExtensionSchema;->findExtensionByNumber(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    move-object v4, v0

    :goto_2
    nop

    .line 2932
    .local v4, "extension":Ljava/lang/Object;
    if-eqz v4, :cond_5

    .line 2933
    if-nez v8, :cond_4

    .line 2934
    :try_start_2
    invoke-virtual/range {p2 .. p3}, Lcom/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v8, v0

    goto :goto_3

    .line 3357
    .end local v4    # "extension":Ljava/lang/Object;
    .end local v9    # "number":I
    .end local v10    # "pos":I
    :catchall_0
    move-exception v0

    move-object/from16 v14, p4

    move-object v1, v12

    goto/16 :goto_18

    .line 2936
    .restart local v4    # "extension":Ljava/lang/Object;
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_4
    :goto_3
    nop

    .line 2937
    move-object v3, v7

    move-object v7, v5

    move-object v5, v3

    move-object v3, v8

    move-object v8, v6

    move-object v6, v3

    move-object/from16 v3, p4

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v8    # "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<TET;>;"
    .local v6, "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<TET;>;"
    .local v7, "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_3
    invoke-virtual/range {v1 .. v8}, Lcom/google/protobuf/ExtensionSchema;->parseExtension(Ljava/lang/Object;Lcom/google/protobuf/Reader;Ljava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/FieldSet;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v15, v4

    move-object v14, v5

    move-object v13, v7

    move-object v5, v8

    move-object v7, v3

    .line 2945
    .end local v4    # "extension":Ljava/lang/Object;
    .end local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v15, "extension":Ljava/lang/Object;
    move-object v5, v0

    move-object v8, v6

    move-object v1, v12

    move-object v7, v14

    goto :goto_0

    .line 3357
    .end local v0    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    .restart local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_1
    move-exception v0

    move-object v14, v5

    move-object v13, v7

    move-object v5, v8

    move-object v7, v3

    move-object v1, v14

    move-object v14, v7

    move-object v7, v1

    move-object v8, v6

    move-object v1, v12

    move-object v6, v5

    move-object v5, v13

    .end local v7    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v13, "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_18

    .line 2947
    .end local v6    # "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<TET;>;"
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "extension":Ljava/lang/Object;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v8    # "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<TET;>;"
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_5
    move-object v15, v4

    move-object v13, v5

    move-object v5, v6

    move-object v14, v7

    move-object/from16 v7, p4

    .end local v4    # "extension":Ljava/lang/Object;
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v15    # "extension":Ljava/lang/Object;
    :try_start_4
    invoke-virtual {v5, v7}, Lcom/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Lcom/google/protobuf/Reader;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v0, :cond_6

    .line 2948
    :try_start_5
    invoke-interface {v7}, Lcom/google/protobuf/Reader;->skipField()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2949
    move-object v1, v12

    move-object v5, v13

    move-object v7, v14

    goto/16 :goto_0

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    :catchall_2
    move-exception v0

    move-object v1, v14

    move-object v14, v7

    move-object v7, v1

    move-object v6, v5

    move-object v1, v12

    goto/16 :goto_17

    .line 2952
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "extension":Ljava/lang/Object;
    :cond_6
    if-nez v13, :cond_7

    .line 2953
    invoke-virtual {v5, v2}, Lcom/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object v13, v0

    .line 2956
    :cond_7
    :try_start_6
    invoke-virtual {v5, v13, v7, v11}, Lcom/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-eqz v0, :cond_8

    .line 2958
    move-object v1, v12

    move-object v5, v13

    move-object v7, v14

    goto/16 :goto_0

    .line 3357
    :cond_8
    iget v0, v12, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v13

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .local v4, "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_4
    iget v1, v12, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v0, v1, :cond_9

    .line 3358
    iget-object v1, v12, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v1, v0

    .line 3359
    move-object/from16 v6, p3

    move-object v1, v12

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    move-object v12, v5

    add-int/lit8 v0, v0, 0x1

    move-object v12, v1

    goto :goto_4

    :cond_9
    move-object v1, v12

    move-object v12, v5

    .line 3362
    .end local v0    # "i":I
    if-eqz v4, :cond_a

    .line 3363
    invoke-virtual {v12, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 2962
    :cond_a
    return-void

    .line 3357
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "extension":Ljava/lang/Object;
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_3
    move-exception v0

    move-object v1, v12

    move-object v12, v5

    goto/16 :goto_6

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_4
    move-exception v0

    move-object v13, v5

    move-object v14, v7

    move-object v1, v12

    move-object/from16 v7, p4

    move-object v12, v6

    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    move-object v5, v13

    goto/16 :goto_18

    .line 2964
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :cond_b
    move-object/from16 v12, p1

    move-object/from16 v2, p3

    move-object v13, v5

    move-object v14, v7

    move-object/from16 v7, p4

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_7
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_14

    move v15, v3

    .line 2967
    .local v15, "typeAndOffset":I
    :try_start_8
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v0
    :try_end_8
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_8 .. :try_end_8} :catch_f
    .catchall {:try_start_8 .. :try_end_8} :catchall_14

    packed-switch v0, :pswitch_data_0

    .line 3329
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    if-nez v13, :cond_10

    .line 3330
    :try_start_9
    invoke-virtual {v12, v2}, Lcom/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_9 .. :try_end_9} :catch_d
    .catchall {:try_start_9 .. :try_end_9} :catchall_11

    goto/16 :goto_c

    .line 3320
    :pswitch_0
    nop

    .line 3321
    :try_start_a
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    .line 3322
    .local v0, "current":Lcom/google/protobuf/MessageLite;
    nop

    .line 3323
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3322
    invoke-interface {v7, v0, v3, v14}, Lcom/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 3324
    invoke-direct {v1, v2, v9, v10, v0}, Lcom/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3325
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3314
    .end local v0    # "current":Lcom/google/protobuf/MessageLite;
    :pswitch_1
    nop

    .line 3315
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readSInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3314
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3316
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3317
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3309
    :pswitch_2
    nop

    .line 3310
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3309
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3311
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3312
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3304
    :pswitch_3
    nop

    .line 3305
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3304
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3306
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3307
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3299
    :pswitch_4
    nop

    .line 3300
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3299
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3301
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3302
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3286
    :pswitch_5
    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readEnum()I

    move-result v0

    .line 3287
    .local v0, "enumValue":I
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 3288
    .local v3, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    if-eqz v3, :cond_d

    invoke-interface {v3, v0}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_5

    .line 3292
    :cond_c
    nop

    .line 3293
    invoke-static {v2, v9, v0, v13, v12}, Lcom/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    .line 3296
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v6, v14

    move-object v14, v7

    move-object v7, v6

    move-object v6, v12

    goto/16 :goto_f

    .line 3289
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_d
    :goto_5
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3290
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3280
    .end local v0    # "enumValue":I
    .end local v3    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    :pswitch_6
    nop

    .line 3281
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3280
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3282
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3283
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3276
    :pswitch_7
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3277
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3278
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3268
    :pswitch_8
    nop

    .line 3269
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    .line 3270
    .local v0, "current":Lcom/google/protobuf/MessageLite;
    nop

    .line 3271
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3270
    invoke-interface {v7, v0, v3, v14}, Lcom/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 3272
    invoke-direct {v1, v2, v9, v10, v0}, Lcom/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3273
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3263
    .end local v0    # "current":Lcom/google/protobuf/MessageLite;
    :pswitch_9
    invoke-direct {v1, v2, v15, v7}, Lcom/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILcom/google/protobuf/Reader;)V

    .line 3264
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3265
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3258
    :pswitch_a
    nop

    .line 3259
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 3258
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3260
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3261
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3253
    :pswitch_b
    nop

    .line 3254
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3253
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3255
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3256
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3248
    :pswitch_c
    nop

    .line 3249
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readFixed64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3248
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3250
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3251
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3243
    :pswitch_d
    nop

    .line 3244
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 3243
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3245
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3246
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3238
    :pswitch_e
    nop

    .line 3239
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readUInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3238
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3240
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3241
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3233
    :pswitch_f
    nop

    .line 3234
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readInt64()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 3233
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3235
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3236
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3228
    :pswitch_10
    nop

    .line 3229
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 3228
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3230
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 3231
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3223
    :pswitch_11
    nop

    .line 3224
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v7}, Lcom/google/protobuf/Reader;->readDouble()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 3223
    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3225
    invoke-direct {v1, v2, v9, v10}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V
    :try_end_a
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 3226
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    goto/16 :goto_b

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_5
    move-exception v0

    :goto_6
    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    goto/16 :goto_16

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_0
    move-exception v0

    move-object v5, v14

    move-object v14, v7

    move-object v7, v5

    goto/16 :goto_10

    .line 3220
    :pswitch_12
    :try_start_b
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v4
    :try_end_b
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    move-object v6, v7

    move v3, v10

    move-object v5, v14

    .end local v10    # "pos":I
    .local v3, "pos":I
    :try_start_c
    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/Reader;)V
    :try_end_c
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 3221
    .end local v3    # "pos":I
    .restart local v10    # "pos":I
    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3338
    .end local v10    # "pos":I
    .restart local v3    # "pos":I
    :catch_1
    move-exception v0

    move v10, v3

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object/from16 v7, p5

    move-object v6, v12

    move-object v5, v13

    .end local v3    # "pos":I
    .restart local v10    # "pos":I
    goto/16 :goto_11

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_6
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    goto/16 :goto_8

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_2
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    goto/16 :goto_9

    .line 3211
    :pswitch_13
    nop

    .line 3213
    :try_start_d
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 3215
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6
    :try_end_d
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 3211
    move-object/from16 v2, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p5

    :try_start_e
    invoke-direct/range {v1 .. v7}, Lcom/google/protobuf/MessageSchema;->readGroupList(Ljava/lang/Object;JLcom/google/protobuf/Reader;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V
    :try_end_e
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    move-object v7, v1

    move-object v14, v5

    .line 3217
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_7
    move-exception v0

    move-object v7, v1

    move-object v14, v5

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_3
    move-exception v0

    move-object v7, v1

    move-object v14, v5

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_11

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_8
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v7, v1

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_4
    move-exception v0

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v7, v1

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_11

    .line 3206
    :pswitch_14
    move-object v14, v7

    move-object v7, v1

    :try_start_f
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3207
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3206
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    .line 3208
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3202
    :pswitch_15
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3203
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3202
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    .line 3204
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3198
    :pswitch_16
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3199
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3198
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    .line 3200
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3194
    :pswitch_17
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3195
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3194
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_f
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_f .. :try_end_f} :catch_a
    .catchall {:try_start_f .. :try_end_f} :catchall_e

    .line 3196
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3180
    :pswitch_18
    move-object v14, v7

    move-object v7, v1

    :try_start_10
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3181
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3182
    .local v3, "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v14, v3}, Lcom/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3183
    nop

    .line 3188
    invoke-direct {v7, v10}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_10
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_10 .. :try_end_10} :catch_6
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 3184
    move-object v1, v2

    move v2, v9

    move-object v6, v12

    move-object v5, v13

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v2, "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_11
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_11
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_11 .. :try_end_11} :catch_5
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    move/from16 v16, v2

    move-object v2, v1

    move/from16 v1, v16

    .end local v2    # "number":I
    .local v1, "number":I
    move-object v5, v0

    .line 3191
    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_f

    .line 3357
    .end local v1    # "number":I
    .end local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_9
    move-exception v0

    move-object v2, v1

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v2    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_5
    move-exception v0

    move/from16 v16, v2

    move-object v2, v1

    move/from16 v1, v16

    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v2    # "number":I
    .restart local v1    # "number":I
    goto/16 :goto_11

    .line 3357
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_a
    move-exception v0

    move-object v5, v13

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_18

    .line 3338
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v15    # "typeAndOffset":I
    :catch_6
    move-exception v0

    move v1, v9

    move-object v5, v13

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_11

    .line 3175
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_19
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_12
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3176
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3175
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    .line 3177
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3171
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1a
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3172
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3171
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    .line 3173
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3167
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1b
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3168
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3167
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    .line 3169
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3163
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1c
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3164
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3163
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    .line 3165
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3159
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1d
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3160
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3159
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    .line 3161
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3155
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1e
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3156
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3155
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    .line 3157
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3151
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_1f
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3152
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3151
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    .line 3153
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3147
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_20
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3148
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3147
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    .line 3149
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3143
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_21
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3144
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3143
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    .line 3145
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3139
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_22
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3140
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3139
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSInt64List(Ljava/util/List;)V

    .line 3141
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3135
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_23
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3136
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3135
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSInt32List(Ljava/util/List;)V

    .line 3137
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3131
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_24
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3132
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3131
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSFixed64List(Ljava/util/List;)V

    .line 3133
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3127
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_25
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3128
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3127
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readSFixed32List(Ljava/util/List;)V
    :try_end_12
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_12 .. :try_end_12} :catch_7
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    .line 3129
    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3357
    .end local v1    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_b
    move-exception v0

    move-object/from16 v6, p1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v1    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_7
    move-exception v0

    move-object/from16 v6, p1

    move v9, v1

    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_11

    .line 3113
    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :pswitch_26
    move-object v14, v7

    move-object v5, v13

    move-object v7, v1

    move v1, v9

    .end local v9    # "number":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v1    # "number":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :try_start_13
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3114
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 3115
    .restart local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v14, v3}, Lcom/google/protobuf/Reader;->readEnumList(Ljava/util/List;)V

    .line 3116
    nop

    .line 3121
    invoke-direct {v7, v10}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v4
    :try_end_13
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_13 .. :try_end_13} :catch_9
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    .line 3117
    move-object v6, v2

    move v2, v1

    move-object v1, v6

    move-object/from16 v6, p1

    .end local v1    # "number":I
    .restart local v2    # "number":I
    :try_start_14
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_14 .. :try_end_14} :catch_8
    .catchall {:try_start_14 .. :try_end_14} :catchall_c

    move v9, v2

    move-object v13, v5

    move-object v12, v6

    move-object v2, v1

    .end local v2    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v5, v0

    .line 3124
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v1, v7

    move-object v6, v12

    move-object/from16 v7, p5

    goto/16 :goto_f

    .line 3357
    .end local v3    # "enumList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_c
    move-exception v0

    move-object v2, v1

    move-object v13, v5

    move-object v12, v6

    move-object v1, v7

    goto :goto_7

    .line 3338
    .restart local v2    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_8
    move-exception v0

    move v9, v2

    move-object v13, v5

    move-object v12, v6

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v7, p5

    .end local v2    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_11

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v15    # "typeAndOffset":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_d
    move-exception v0

    move-object/from16 v12, p1

    move-object v13, v5

    move-object v1, v7

    move-object v6, v12

    :goto_7
    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v1    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_9
    move-exception v0

    move-object/from16 v12, p1

    move v9, v1

    move-object v13, v5

    move-object v1, v7

    move-object v6, v12

    move-object/from16 v7, p5

    .end local v1    # "number":I
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v9    # "number":I
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto/16 :goto_11

    .line 3108
    :pswitch_27
    move-object v14, v7

    move-object v7, v1

    :try_start_15
    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3109
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3108
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readUInt32List(Ljava/util/List;)V

    .line 3110
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3104
    :pswitch_28
    move-object v14, v7

    move-object v7, v1

    iget-object v0, v7, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3105
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3104
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readBytesList(Ljava/util/List;)V
    :try_end_15
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_15 .. :try_end_15} :catch_a
    .catchall {:try_start_15 .. :try_end_15} :catchall_e

    .line 3106
    move-object v1, v7

    move-object/from16 v7, p5

    goto/16 :goto_b

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_e
    move-exception v0

    move-object v1, v7

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_18

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_a
    move-exception v0

    move-object v1, v7

    move-object v6, v12

    move-object v5, v13

    move-object/from16 v7, p5

    goto/16 :goto_11

    .line 3095
    :pswitch_29
    move-object v14, v7

    move-object v7, v1

    .line 3099
    :try_start_16
    invoke-direct {v7, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v5
    :try_end_16
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_16 .. :try_end_16} :catch_c
    .catchall {:try_start_16 .. :try_end_16} :catchall_10

    .line 3095
    move-object/from16 v6, p5

    move-object v1, v7

    move-object v4, v14

    move v3, v15

    .end local v15    # "typeAndOffset":I
    .local v3, "typeAndOffset":I
    :try_start_17
    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->readMessageList(Ljava/lang/Object;ILcom/google/protobuf/Reader;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V
    :try_end_17
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_17 .. :try_end_17} :catch_b
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    move-object v7, v6

    .line 3101
    .end local v3    # "typeAndOffset":I
    .restart local v15    # "typeAndOffset":I
    goto/16 :goto_b

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_f
    move-exception v0

    move-object v14, v4

    goto/16 :goto_15

    .line 3338
    .restart local v3    # "typeAndOffset":I
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    :catch_b
    move-exception v0

    move v15, v3

    move-object v14, v4

    move-object v7, v6

    move-object v6, v12

    move-object v5, v13

    .end local v3    # "typeAndOffset":I
    .restart local v15    # "typeAndOffset":I
    goto/16 :goto_11

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_10
    move-exception v0

    move-object v1, v7

    :goto_8
    move-object/from16 v7, p5

    goto/16 :goto_16

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_c
    move-exception v0

    move-object v1, v7

    :goto_9
    move-object/from16 v7, p5

    goto/16 :goto_10

    .line 3091
    :pswitch_2a
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    :try_start_18
    invoke-direct {v1, v2, v15, v14}, Lcom/google/protobuf/MessageSchema;->readStringList(Ljava/lang/Object;ILcom/google/protobuf/Reader;)V

    .line 3092
    goto/16 :goto_b

    .line 3087
    :pswitch_2b
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3088
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3087
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readBoolList(Ljava/util/List;)V

    .line 3089
    goto/16 :goto_b

    .line 3083
    :pswitch_2c
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3084
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3083
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFixed32List(Ljava/util/List;)V

    .line 3085
    goto/16 :goto_b

    .line 3079
    :pswitch_2d
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3080
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3079
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFixed64List(Ljava/util/List;)V

    .line 3081
    goto/16 :goto_b

    .line 3075
    :pswitch_2e
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3076
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3075
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readInt32List(Ljava/util/List;)V

    .line 3077
    goto/16 :goto_b

    .line 3071
    :pswitch_2f
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3072
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3071
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readUInt64List(Ljava/util/List;)V

    .line 3073
    goto/16 :goto_b

    .line 3067
    :pswitch_30
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3068
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3067
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readInt64List(Ljava/util/List;)V

    .line 3069
    goto/16 :goto_b

    .line 3063
    :pswitch_31
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3064
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3063
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readFloatList(Ljava/util/List;)V

    .line 3065
    goto/16 :goto_b

    .line 3059
    :pswitch_32
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    iget-object v0, v1, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 3060
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 3059
    invoke-interface {v14, v0}, Lcom/google/protobuf/Reader;->readDoubleList(Ljava/util/List;)V

    .line 3061
    goto/16 :goto_b

    .line 3052
    :pswitch_33
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    .line 3053
    .restart local v0    # "current":Lcom/google/protobuf/MessageLite;
    nop

    .line 3054
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3053
    invoke-interface {v14, v0, v3, v7}, Lcom/google/protobuf/Reader;->mergeGroupField(Ljava/lang/Object;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 3055
    invoke-direct {v1, v2, v10, v0}, Lcom/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 3056
    goto/16 :goto_b

    .line 3047
    .end local v0    # "current":Lcom/google/protobuf/MessageLite;
    :pswitch_34
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readSInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3048
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3049
    goto/16 :goto_b

    .line 3043
    :pswitch_35
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readSInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3044
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3045
    goto/16 :goto_b

    .line 3039
    :pswitch_36
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readSFixed64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 3040
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3041
    goto/16 :goto_b

    .line 3035
    :pswitch_37
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readSFixed32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3036
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3037
    goto/16 :goto_b

    .line 3022
    :pswitch_38
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readEnum()I

    move-result v0

    .line 3023
    .local v0, "enumValue":I
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 3024
    .local v3, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    if-eqz v3, :cond_f

    invoke-interface {v3, v0}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_a

    .line 3028
    :cond_e
    nop

    .line 3029
    invoke-static {v2, v9, v0, v13, v12}, Lcom/google/protobuf/SchemaUtil;->storeUnknownEnum(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    .line 3032
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    move-object v6, v12

    goto/16 :goto_f

    .line 3025
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_f
    :goto_a
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v4

    invoke-static {v2, v4, v5, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3026
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_b

    .line 3017
    .end local v0    # "enumValue":I
    .end local v3    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    :pswitch_39
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readUInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 3018
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3019
    goto/16 :goto_b

    .line 3013
    :pswitch_3a
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3014
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3015
    goto/16 :goto_b

    .line 3006
    :pswitch_3b
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    .line 3007
    .local v0, "current":Lcom/google/protobuf/MessageLite;
    nop

    .line 3008
    invoke-direct {v1, v10}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3007
    invoke-interface {v14, v0, v3, v7}, Lcom/google/protobuf/Reader;->mergeMessageField(Ljava/lang/Object;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 3009
    invoke-direct {v1, v2, v10, v0}, Lcom/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 3010
    goto/16 :goto_b

    .line 3001
    .end local v0    # "current":Lcom/google/protobuf/MessageLite;
    :pswitch_3c
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-direct {v1, v2, v15, v14}, Lcom/google/protobuf/MessageSchema;->readString(Ljava/lang/Object;ILcom/google/protobuf/Reader;)V

    .line 3002
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 3003
    goto/16 :goto_b

    .line 2997
    :pswitch_3d
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readBool()Z

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 2998
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2999
    goto/16 :goto_b

    .line 2993
    :pswitch_3e
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readFixed32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 2994
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2995
    goto/16 :goto_b

    .line 2989
    :pswitch_3f
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readFixed64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 2990
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2991
    goto/16 :goto_b

    .line 2985
    :pswitch_40
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readInt32()I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 2986
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2987
    goto :goto_b

    .line 2981
    :pswitch_41
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readUInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 2982
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2983
    goto :goto_b

    .line 2977
    :pswitch_42
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readInt64()J

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 2978
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2979
    goto :goto_b

    .line 2973
    :pswitch_43
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readFloat()F

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lcom/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 2974
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 2975
    goto :goto_b

    .line 2969
    :pswitch_44
    move-object/from16 v16, v14

    move-object v14, v7

    move-object/from16 v7, v16

    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    invoke-interface {v14}, Lcom/google/protobuf/Reader;->readDouble()D

    move-result-wide v5

    invoke-static {v2, v3, v4, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 2970
    invoke-direct {v1, v2, v10}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V
    :try_end_18
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_18 .. :try_end_18} :catch_d
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    .line 2971
    nop

    .line 3354
    :goto_b
    move-object v6, v12

    move-object v5, v13

    goto :goto_f

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_11
    move-exception v0

    goto/16 :goto_16

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_d
    move-exception v0

    goto :goto_10

    .line 3330
    :goto_c
    move-object v5, v0

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    goto :goto_d

    .line 3329
    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_10
    move-object v5, v13

    .line 3332
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_d
    :try_start_19
    invoke-virtual {v12, v5, v14, v11}, Lcom/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/google/protobuf/Reader;I)Z

    move-result v0
    :try_end_19
    .catch Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException; {:try_start_19 .. :try_end_19} :catch_e
    .catchall {:try_start_19 .. :try_end_19} :catchall_12

    if-nez v0, :cond_13

    .line 3357
    iget v0, v1, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "i":I
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_e
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v0, v3, :cond_11

    .line 3358
    iget-object v3, v1, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v0

    .line 3359
    move-object/from16 v6, p3

    move-object v5, v12

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    move-object v6, v5

    add-int/lit8 v0, v0, 0x1

    move-object v12, v6

    goto :goto_e

    :cond_11
    move-object v6, v12

    .line 3362
    .end local v0    # "i":I
    if-eqz v4, :cond_12

    .line 3363
    invoke-virtual {v6, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3334
    :cond_12
    return-void

    .line 3332
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_13
    move-object v6, v12

    .line 3354
    :goto_f
    goto/16 :goto_14

    .line 3357
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    :catchall_12
    move-exception v0

    move-object v6, v12

    goto/16 :goto_18

    .line 3338
    .restart local v9    # "number":I
    .restart local v10    # "pos":I
    .restart local v15    # "typeAndOffset":I
    :catch_e
    move-exception v0

    move-object v6, v12

    goto :goto_11

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catch_f
    move-exception v0

    move-object v6, v14

    move-object v14, v7

    move-object v7, v6

    :goto_10
    move-object v6, v12

    move-object v5, v13

    .line 3341
    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v0, "e":Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :goto_11
    :try_start_1a
    invoke-virtual {v6, v14}, Lcom/google/protobuf/UnknownFieldSchema;->shouldDiscardUnknownFields(Lcom/google/protobuf/Reader;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 3342
    invoke-interface {v14}, Lcom/google/protobuf/Reader;->skipField()Z

    move-result v3
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_13

    if-nez v3, :cond_1a

    .line 3357
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v11, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v11, "i":I
    :goto_12
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v11, v3, :cond_14

    .line 3358
    iget-object v3, v1, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v11

    .line 3359
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    move-object v6, v5

    add-int/lit8 v11, v11, 0x1

    goto :goto_12

    .line 3362
    .end local v11    # "i":I
    :cond_14
    if-eqz v4, :cond_15

    .line 3363
    invoke-virtual {v6, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3343
    :cond_15
    return-void

    .line 3346
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_16
    if-nez v5, :cond_17

    .line 3347
    :try_start_1b
    invoke-virtual {v6, v2}, Lcom/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    .line 3349
    :cond_17
    invoke-virtual {v6, v5, v14, v11}, Lcom/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/google/protobuf/Reader;I)Z

    move-result v3
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    if-nez v3, :cond_1a

    .line 3357
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v11, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v11    # "i":I
    :goto_13
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v11, v3, :cond_18

    .line 3358
    iget-object v3, v1, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v11

    .line 3359
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    move-object v6, v5

    add-int/lit8 v11, v11, 0x1

    goto :goto_13

    .line 3362
    .end local v11    # "i":I
    :cond_18
    if-eqz v4, :cond_19

    .line 3363
    invoke-virtual {v6, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3351
    :cond_19
    return-void

    .line 3355
    .end local v0    # "e":Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;
    .end local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .end local v9    # "number":I
    .end local v10    # "pos":I
    .end local v15    # "typeAndOffset":I
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :cond_1a
    :goto_14
    goto/16 :goto_0

    .line 3357
    :catchall_13
    move-exception v0

    goto :goto_18

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_14
    move-exception v0

    move-object v6, v14

    move-object v14, v7

    :goto_15
    move-object v7, v6

    :goto_16
    move-object v6, v12

    :goto_17
    move-object v5, v13

    goto :goto_18

    .end local v13    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    :catchall_15
    move-exception v0

    move-object/from16 v6, p1

    move-object/from16 v2, p3

    move-object/from16 v14, p4

    move-object v13, v5

    :goto_18
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move v9, v3

    move-object v4, v5

    .end local v5    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .restart local v4    # "unknownFields":Ljava/lang/Object;, "TUB;"
    .local v9, "i":I
    :goto_19
    iget v3, v1, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v9, v3, :cond_1b

    .line 3358
    iget-object v3, v1, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v9

    .line 3359
    move-object/from16 v6, p3

    move-object/from16 v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 3357
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p0

    move-object v6, v5

    goto :goto_19

    :cond_1b
    move-object v5, v6

    .line 3362
    .end local v9    # "i":I
    if-eqz v4, :cond_1c

    .line 3363
    invoke-virtual {v5, v2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3365
    :cond_1c
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final mergeMap(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/Reader;)V
    .locals 5
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "pos"    # I
    .param p3, "mapDefaultEntry"    # Ljava/lang/Object;
    .param p4, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .param p5, "reader"    # Lcom/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "pos",
            "mapDefaultEntry",
            "extensionRegistry",
            "reader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/lang/Object;",
            "Lcom/google/protobuf/ExtensionRegistryLite;",
            "Lcom/google/protobuf/Reader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4347
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    invoke-static {v0}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4348
    .local v0, "offset":J
    invoke-static {p1, v0, v1}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 4353
    .local v2, "mapField":Ljava/lang/Object;
    if-nez v2, :cond_0

    .line 4354
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v3, p3}, Lcom/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4355
    invoke-static {p1, v0, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 4356
    :cond_0
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v2}, Lcom/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 4357
    move-object v3, v2

    .line 4358
    .local v3, "oldMapField":Ljava/lang/Object;
    iget-object v4, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v4, p3}, Lcom/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 4359
    iget-object v4, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v4, v2, v3}, Lcom/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4360
    invoke-static {p1, v0, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4362
    .end local v3    # "oldMapField":Ljava/lang/Object;
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 4363
    invoke-interface {v3, v2}, Lcom/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    iget-object v4, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 4364
    invoke-interface {v4, p3}, Lcom/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$Metadata;

    move-result-object v4

    .line 4362
    invoke-interface {p5, v3, v4, p4}, Lcom/google/protobuf/Reader;->readMap(Ljava/util/Map;Lcom/google/protobuf/MapEntryLite$Metadata;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 4366
    return-void
.end method

.method private mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 8
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "targetParent",
            "sourceParent",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1340
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "targetParent":Ljava/lang/Object;, "TT;"
    .local p2, "sourceParent":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1341
    return-void

    .line 1344
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1345
    .local v0, "typeAndOffset":I
    invoke-static {v0}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1347
    .local v1, "offset":J
    sget-object v3, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 1348
    .local v3, "source":Ljava/lang/Object;
    if-eqz v3, :cond_4

    .line 1353
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v4

    .line 1354
    .local v4, "fieldSchema":Lcom/google/protobuf/Schema;
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1355
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1357
    sget-object v5, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 1360
    :cond_1
    invoke-interface {v4}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1361
    .local v5, "copyOfSource":Ljava/lang/Object;
    invoke-interface {v4, v5, v3}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1362
    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1364
    .end local v5    # "copyOfSource":Ljava/lang/Object;
    :goto_0
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 1365
    return-void

    .line 1369
    :cond_2
    sget-object v5, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1370
    .local v5, "target":Ljava/lang/Object;
    invoke-static {v5}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 1371
    invoke-interface {v4}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v6

    .line 1372
    .local v6, "newInstance":Ljava/lang/Object;
    invoke-interface {v4, v6, v5}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1373
    sget-object v7, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, p1, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1374
    move-object v5, v6

    .line 1376
    .end local v6    # "newInstance":Ljava/lang/Object;
    :cond_3
    invoke-interface {v4, v5, v3}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1377
    return-void

    .line 1349
    .end local v4    # "fieldSchema":Lcom/google/protobuf/Schema;
    .end local v5    # "target":Ljava/lang/Object;
    :cond_4
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Source subfield "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1350
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is present but null: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 8
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "targetParent",
            "sourceParent",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1380
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "targetParent":Ljava/lang/Object;, "TT;"
    .local p2, "sourceParent":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v0

    .line 1381
    .local v0, "number":I
    invoke-direct {p0, p2, v0, p3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1382
    return-void

    .line 1385
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1386
    .local v1, "offset":J
    sget-object v3, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p2, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 1387
    .local v3, "source":Ljava/lang/Object;
    if-eqz v3, :cond_4

    .line 1392
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v4

    .line 1393
    .local v4, "fieldSchema":Lcom/google/protobuf/Schema;
    invoke-direct {p0, p1, v0, p3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_2

    .line 1394
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1396
    sget-object v5, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 1399
    :cond_1
    invoke-interface {v4}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v5

    .line 1400
    .local v5, "copyOfSource":Ljava/lang/Object;
    invoke-interface {v4, v5, v3}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1401
    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v1, v2, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1403
    .end local v5    # "copyOfSource":Ljava/lang/Object;
    :goto_0
    invoke-direct {p0, p1, v0, p3}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 1404
    return-void

    .line 1408
    :cond_2
    sget-object v5, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 1409
    .local v5, "target":Ljava/lang/Object;
    invoke-static {v5}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 1410
    invoke-interface {v4}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v6

    .line 1411
    .local v6, "newInstance":Ljava/lang/Object;
    invoke-interface {v4, v6, v5}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1412
    sget-object v7, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v7, p1, v1, v2, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1413
    move-object v5, v6

    .line 1415
    .end local v6    # "newInstance":Ljava/lang/Object;
    :cond_3
    invoke-interface {v4, v5, v3}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1416
    return-void

    .line 1388
    .end local v4    # "fieldSchema":Lcom/google/protobuf/Schema;
    .end local v5    # "target":Ljava/lang/Object;
    :cond_4
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Source subfield "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1389
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is present but null: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 6
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "other",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;I)V"
        }
    .end annotation

    .line 1157
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v0

    .line 1158
    .local v0, "typeAndOffset":I
    invoke-static {v0}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 1159
    .local v1, "offset":J
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 1161
    .local v3, "number":I
    invoke-static {v0}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v4

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_0

    .line 1332
    :pswitch_0
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1333
    goto/16 :goto_0

    .line 1326
    :pswitch_1
    invoke-direct {p0, p2, v3, p3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1327
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1328
    invoke-direct {p0, p1, v3, p3}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_0

    .line 1317
    :pswitch_2
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->mergeOneofMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1318
    goto/16 :goto_0

    .line 1310
    :pswitch_3
    invoke-direct {p0, p2, v3, p3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1311
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1312
    invoke-direct {p0, p1, v3, p3}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    goto/16 :goto_0

    .line 1299
    :pswitch_4
    iget-object v4, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-static {v4, p1, p2, v1, v2}, Lcom/google/protobuf/SchemaUtil;->mergeMap(Lcom/google/protobuf/MapFieldSchema;Ljava/lang/Object;Ljava/lang/Object;J)V

    .line 1300
    goto/16 :goto_0

    .line 1296
    :pswitch_5
    iget-object v4, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    invoke-interface {v4, p1, p2, v1, v2}, Lcom/google/protobuf/ListFieldSchema;->mergeListsAt(Ljava/lang/Object;Ljava/lang/Object;J)V

    .line 1297
    goto/16 :goto_0

    .line 1262
    :pswitch_6
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1263
    goto/16 :goto_0

    .line 1256
    :pswitch_7
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1257
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1258
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1250
    :pswitch_8
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1251
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1252
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1244
    :pswitch_9
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1245
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1246
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1238
    :pswitch_a
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1239
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1240
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1232
    :pswitch_b
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1233
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1234
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1226
    :pswitch_c
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1227
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1228
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1220
    :pswitch_d
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1221
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1222
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1217
    :pswitch_e
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->mergeMessage(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1218
    goto/16 :goto_0

    .line 1211
    :pswitch_f
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1212
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 1213
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1205
    :pswitch_10
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1206
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 1207
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1199
    :pswitch_11
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1200
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1201
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1193
    :pswitch_12
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1194
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1195
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1187
    :pswitch_13
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1188
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 1189
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1181
    :pswitch_14
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1182
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1183
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1175
    :pswitch_15
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1176
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putLong(Ljava/lang/Object;JJ)V

    .line 1177
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1169
    :pswitch_16
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1170
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 1171
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    goto :goto_0

    .line 1163
    :pswitch_17
    invoke-direct {p0, p2, p3}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1164
    invoke-static {p2, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {p1, v1, v2, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 1165
    invoke-direct {p0, p1, p3}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 1337
    :cond_0
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 5
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4198
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v0

    .line 4199
    .local v0, "fieldSchema":Lcom/google/protobuf/Schema;
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    .line 4202
    .local v1, "offset":J
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 4203
    invoke-interface {v0}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 4207
    :cond_0
    sget-object v3, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 4208
    .local v3, "current":Ljava/lang/Object;
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 4209
    return-object v3

    .line 4213
    :cond_1
    invoke-interface {v0}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 4214
    .local v4, "newMessage":Ljava/lang/Object;
    if-eqz v3, :cond_2

    .line 4215
    invoke-interface {v0, v4, v3}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4217
    :cond_2
    return-object v4
.end method

.method private mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 4
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "fieldNumber",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4226
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v0

    .line 4229
    .local v0, "fieldSchema":Lcom/google/protobuf/Schema;
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4230
    invoke-interface {v0}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 4234
    :cond_0
    sget-object v1, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    invoke-static {v2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 4235
    .local v1, "current":Ljava/lang/Object;
    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4236
    return-object v1

    .line 4240
    :cond_1
    invoke-interface {v0}, Lcom/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v2

    .line 4241
    .local v2, "newMessage":Ljava/lang/Object;
    if-eqz v1, :cond_2

    .line 4242
    invoke-interface {v0, v2, v1}, Lcom/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4244
    :cond_2
    return-object v2
.end method

.method static newSchema(Ljava/lang/Class;Lcom/google/protobuf/MessageInfo;Lcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)Lcom/google/protobuf/MessageSchema;
    .locals 7
    .param p1, "messageInfo"    # Lcom/google/protobuf/MessageInfo;
    .param p2, "newInstanceSchema"    # Lcom/google/protobuf/NewInstanceSchema;
    .param p3, "listFieldSchema"    # Lcom/google/protobuf/ListFieldSchema;
    .param p6, "mapFieldSchema"    # Lcom/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "messageClass",
            "messageInfo",
            "newInstanceSchema",
            "listFieldSchema",
            "unknownFieldSchema",
            "extensionSchema",
            "mapFieldSchema"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/google/protobuf/MessageInfo;",
            "Lcom/google/protobuf/NewInstanceSchema;",
            "Lcom/google/protobuf/ListFieldSchema;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Lcom/google/protobuf/ExtensionSchema<",
            "*>;",
            "Lcom/google/protobuf/MapFieldSchema;",
            ")",
            "Lcom/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 231
    .local p0, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p4, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local p5, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    instance-of v0, p1, Lcom/google/protobuf/RawMessageInfo;

    if-eqz v0, :cond_0

    .line 232
    move-object v1, p1

    check-cast v1, Lcom/google/protobuf/RawMessageInfo;

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .end local p2    # "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .end local p3    # "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .end local p4    # "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .end local p5    # "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .end local p6    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    .local v2, "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .local v3, "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .local v4, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local v5, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .local v6, "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/MessageSchema;->newSchemaForRawMessageInfo(Lcom/google/protobuf/RawMessageInfo;Lcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)Lcom/google/protobuf/MessageSchema;

    move-result-object p2

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    .end local v6    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    .local v1, "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .local v2, "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .local v3, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local v4, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .local v5, "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    return-object p2

    .line 241
    .end local v1    # "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .end local v2    # "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .end local v3    # "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .end local v4    # "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .end local v5    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    .restart local p2    # "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .restart local p3    # "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .restart local p4    # "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .restart local p5    # "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .restart local p6    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    :cond_0
    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .end local p2    # "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .end local p3    # "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .end local p4    # "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .end local p5    # "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .end local p6    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    .restart local v1    # "newInstanceSchema":Lcom/google/protobuf/NewInstanceSchema;
    .restart local v2    # "listFieldSchema":Lcom/google/protobuf/ListFieldSchema;
    .restart local v3    # "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .restart local v4    # "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    .restart local v5    # "mapFieldSchema":Lcom/google/protobuf/MapFieldSchema;
    move-object v0, p1

    check-cast v0, Lcom/google/protobuf/StructuralMessageInfo;

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->newSchemaForMessageInfo(Lcom/google/protobuf/StructuralMessageInfo;Lcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)Lcom/google/protobuf/MessageSchema;

    move-result-object p2

    return-object p2
.end method

.method static newSchemaForMessageInfo(Lcom/google/protobuf/StructuralMessageInfo;Lcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)Lcom/google/protobuf/MessageSchema;
    .locals 26
    .param p0, "messageInfo"    # Lcom/google/protobuf/StructuralMessageInfo;
    .param p1, "newInstanceSchema"    # Lcom/google/protobuf/NewInstanceSchema;
    .param p2, "listFieldSchema"    # Lcom/google/protobuf/ListFieldSchema;
    .param p5, "mapFieldSchema"    # Lcom/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "messageInfo",
            "newInstanceSchema",
            "listFieldSchema",
            "unknownFieldSchema",
            "extensionSchema",
            "mapFieldSchema"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/StructuralMessageInfo;",
            "Lcom/google/protobuf/NewInstanceSchema;",
            "Lcom/google/protobuf/ListFieldSchema;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Lcom/google/protobuf/ExtensionSchema<",
            "*>;",
            "Lcom/google/protobuf/MapFieldSchema;",
            ")",
            "Lcom/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 633
    .local p3, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local p4, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/StructuralMessageInfo;->getFields()[Lcom/google/protobuf/FieldInfo;

    move-result-object v0

    .line 636
    .local v0, "fis":[Lcom/google/protobuf/FieldInfo;
    array-length v1, v0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 637
    const/4 v1, 0x0

    .line 638
    .local v1, "minFieldNumber":I
    const/4 v3, 0x0

    move v7, v1

    move v8, v3

    .local v3, "maxFieldNumber":I
    goto :goto_0

    .line 640
    .end local v1    # "minFieldNumber":I
    .end local v3    # "maxFieldNumber":I
    :cond_0
    aget-object v1, v0, v2

    invoke-virtual {v1}, Lcom/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v1

    .line 641
    .restart local v1    # "minFieldNumber":I
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    aget-object v3, v0, v3

    invoke-virtual {v3}, Lcom/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v3

    move v7, v1

    move v8, v3

    .line 644
    .end local v1    # "minFieldNumber":I
    .local v7, "minFieldNumber":I
    .local v8, "maxFieldNumber":I
    :goto_0
    array-length v1, v0

    .line 646
    .local v1, "numEntries":I
    mul-int/lit8 v3, v1, 0x3

    new-array v5, v3, [I

    .line 647
    .local v5, "buffer":[I
    mul-int/lit8 v3, v1, 0x2

    new-array v6, v3, [Ljava/lang/Object;

    .line 649
    .local v6, "objects":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 650
    .local v3, "mapFieldCount":I
    const/4 v4, 0x0

    .line 651
    .local v4, "oneofCount":I
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 652
    .local v9, "oneofsSeen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    array-length v10, v0

    move v11, v2

    :goto_1
    if-ge v11, v10, :cond_3

    aget-object v12, v0, v11

    .line 654
    .local v12, "fi":Lcom/google/protobuf/FieldInfo;
    invoke-virtual {v12}, Lcom/google/protobuf/FieldInfo;->getType()Lcom/google/protobuf/FieldType;

    move-result-object v13

    sget-object v14, Lcom/google/protobuf/FieldType;->MAP:Lcom/google/protobuf/FieldType;

    if-ne v13, v14, :cond_1

    .line 655
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 656
    :cond_1
    invoke-virtual {v12}, Lcom/google/protobuf/FieldInfo;->getOneof()Lcom/google/protobuf/OneofInfo;

    move-result-object v13

    move-object v14, v13

    .local v14, "oneof":Lcom/google/protobuf/OneofInfo;
    if-eqz v13, :cond_2

    .line 657
    invoke-virtual {v14}, Lcom/google/protobuf/OneofInfo;->getId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2

    .line 658
    add-int/lit8 v4, v4, 0x1

    .line 652
    .end local v12    # "fi":Lcom/google/protobuf/FieldInfo;
    .end local v14    # "oneof":Lcom/google/protobuf/OneofInfo;
    :cond_2
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 662
    :cond_3
    if-lez v3, :cond_4

    new-array v10, v3, [I

    goto :goto_3

    :cond_4
    sget-object v10, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 663
    .local v10, "mapFieldPositions":[I
    :goto_3
    if-lez v4, :cond_5

    new-array v11, v4, [I

    goto :goto_4

    :cond_5
    sget-object v11, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 664
    .local v11, "oneofFieldPositions":[I
    :goto_4
    const/4 v3, 0x0

    .line 665
    const/4 v4, 0x0

    .line 666
    invoke-interface {v9}, Ljava/util/Set;->clear()V

    .line 668
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/StructuralMessageInfo;->getCheckInitialized()[I

    move-result-object v12

    .line 669
    .local v12, "checkInitialized":[I
    if-nez v12, :cond_6

    .line 670
    sget-object v12, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 672
    :cond_6
    const/4 v13, 0x0

    .line 674
    .local v13, "checkInitializedIndex":I
    const/4 v14, 0x0

    .line 675
    .local v14, "fieldIndex":I
    const/4 v15, 0x0

    move/from16 v19, v4

    move v4, v13

    move v13, v14

    .end local v14    # "fieldIndex":I
    .local v4, "checkInitializedIndex":I
    .local v13, "fieldIndex":I
    .local v15, "bufferIndex":I
    .local v19, "oneofCount":I
    :goto_5
    array-length v14, v0

    if-ge v13, v14, :cond_a

    .line 676
    aget-object v14, v0, v13

    .line 677
    .local v14, "fi":Lcom/google/protobuf/FieldInfo;
    invoke-virtual {v14}, Lcom/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v2

    .line 681
    .local v2, "fieldNumber":I
    invoke-static {v14, v5, v15, v6}, Lcom/google/protobuf/MessageSchema;->storeFieldData(Lcom/google/protobuf/FieldInfo;[II[Ljava/lang/Object;)V

    .line 684
    move-object/from16 v20, v0

    .end local v0    # "fis":[Lcom/google/protobuf/FieldInfo;
    .local v20, "fis":[Lcom/google/protobuf/FieldInfo;
    array-length v0, v12

    if-ge v4, v0, :cond_7

    aget v0, v12, v4

    if-ne v0, v2, :cond_7

    .line 686
    add-int/lit8 v0, v4, 0x1

    .end local v4    # "checkInitializedIndex":I
    .local v0, "checkInitializedIndex":I
    aput v15, v12, v4

    move v4, v0

    .line 690
    .end local v0    # "checkInitializedIndex":I
    .restart local v4    # "checkInitializedIndex":I
    :cond_7
    invoke-virtual {v14}, Lcom/google/protobuf/FieldInfo;->getType()Lcom/google/protobuf/FieldType;

    move-result-object v0

    move/from16 v21, v1

    .end local v1    # "numEntries":I
    .local v21, "numEntries":I
    sget-object v1, Lcom/google/protobuf/FieldType;->MAP:Lcom/google/protobuf/FieldType;

    if-ne v0, v1, :cond_8

    .line 691
    add-int/lit8 v0, v3, 0x1

    .end local v3    # "mapFieldCount":I
    .local v0, "mapFieldCount":I
    aput v15, v10, v3

    move v3, v0

    goto :goto_6

    .line 692
    .end local v0    # "mapFieldCount":I
    .restart local v3    # "mapFieldCount":I
    :cond_8
    invoke-virtual {v14}, Lcom/google/protobuf/FieldInfo;->getOneof()Lcom/google/protobuf/OneofInfo;

    move-result-object v0

    move-object v1, v0

    .local v1, "oneof":Lcom/google/protobuf/OneofInfo;
    if-eqz v0, :cond_9

    .line 693
    invoke-virtual {v1}, Lcom/google/protobuf/OneofInfo;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 694
    add-int/lit8 v0, v19, 0x1

    .end local v19    # "oneofCount":I
    .local v0, "oneofCount":I
    aput v15, v11, v19

    move/from16 v19, v0

    .line 698
    .end local v0    # "oneofCount":I
    .end local v1    # "oneof":Lcom/google/protobuf/OneofInfo;
    .restart local v19    # "oneofCount":I
    :cond_9
    :goto_6
    nop

    .end local v2    # "fieldNumber":I
    .end local v14    # "fi":Lcom/google/protobuf/FieldInfo;
    add-int/lit8 v13, v13, 0x1

    .line 675
    add-int/lit8 v15, v15, 0x3

    move-object/from16 v0, v20

    move/from16 v1, v21

    const/4 v2, 0x0

    goto :goto_5

    .end local v20    # "fis":[Lcom/google/protobuf/FieldInfo;
    .end local v21    # "numEntries":I
    .local v0, "fis":[Lcom/google/protobuf/FieldInfo;
    .local v1, "numEntries":I
    :cond_a
    move-object/from16 v20, v0

    move/from16 v21, v1

    .line 701
    .end local v0    # "fis":[Lcom/google/protobuf/FieldInfo;
    .end local v1    # "numEntries":I
    .end local v15    # "bufferIndex":I
    .restart local v20    # "fis":[Lcom/google/protobuf/FieldInfo;
    .restart local v21    # "numEntries":I
    array-length v0, v12

    array-length v1, v10

    add-int/2addr v0, v1

    array-length v1, v11

    add-int/2addr v0, v1

    .line 704
    .local v0, "combinedLength":I
    if-lez v0, :cond_b

    .line 705
    new-array v1, v0, [I

    .line 706
    .local v1, "combined":[I
    array-length v2, v12

    const/4 v14, 0x0

    invoke-static {v12, v14, v1, v14, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 707
    array-length v2, v12

    array-length v15, v10

    invoke-static {v10, v14, v1, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 709
    array-length v2, v12

    array-length v15, v10

    add-int/2addr v2, v15

    array-length v15, v11

    invoke-static {v11, v14, v1, v2, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_7

    .line 716
    .end local v1    # "combined":[I
    :cond_b
    sget-object v1, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 719
    .restart local v1    # "combined":[I
    :goto_7
    move v2, v4

    .end local v4    # "checkInitializedIndex":I
    .local v2, "checkInitializedIndex":I
    new-instance v4, Lcom/google/protobuf/MessageSchema;

    .line 724
    move-object v14, v9

    .end local v9    # "oneofsSeen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local v14, "oneofsSeen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/StructuralMessageInfo;->getDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v9

    array-length v15, v12

    move/from16 v22, v0

    .end local v0    # "combinedLength":I
    .local v22, "combinedLength":I
    array-length v0, v12

    move/from16 v16, v0

    array-length v0, v10

    add-int v0, v16, v0

    move-object/from16 v16, v10

    .end local v10    # "mapFieldPositions":[I
    .local v16, "mapFieldPositions":[I
    const/4 v10, 0x1

    move-object/from16 v17, p4

    move-object/from16 v18, p5

    move/from16 v24, v2

    move-object v2, v11

    move-object/from16 v25, v12

    move/from16 v23, v13

    move v12, v15

    move-object/from16 v15, p2

    move v13, v0

    move-object v11, v1

    move-object v0, v14

    move-object/from16 v1, v16

    move-object/from16 v14, p1

    move-object/from16 v16, p3

    .end local v12    # "checkInitialized":[I
    .end local v13    # "fieldIndex":I
    .end local v14    # "oneofsSeen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .end local v16    # "mapFieldPositions":[I
    .local v0, "oneofsSeen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    .local v1, "mapFieldPositions":[I
    .local v2, "oneofFieldPositions":[I
    .local v11, "combined":[I
    .local v23, "fieldIndex":I
    .local v24, "checkInitializedIndex":I
    .local v25, "checkInitialized":[I
    invoke-direct/range {v4 .. v18}, Lcom/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)V

    .line 719
    return-object v4
.end method

.method static newSchemaForRawMessageInfo(Lcom/google/protobuf/RawMessageInfo;Lcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)Lcom/google/protobuf/MessageSchema;
    .locals 38
    .param p0, "messageInfo"    # Lcom/google/protobuf/RawMessageInfo;
    .param p1, "newInstanceSchema"    # Lcom/google/protobuf/NewInstanceSchema;
    .param p2, "listFieldSchema"    # Lcom/google/protobuf/ListFieldSchema;
    .param p5, "mapFieldSchema"    # Lcom/google/protobuf/MapFieldSchema;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "messageInfo",
            "newInstanceSchema",
            "listFieldSchema",
            "unknownFieldSchema",
            "extensionSchema",
            "mapFieldSchema"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/RawMessageInfo;",
            "Lcom/google/protobuf/NewInstanceSchema;",
            "Lcom/google/protobuf/ListFieldSchema;",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "**>;",
            "Lcom/google/protobuf/ExtensionSchema<",
            "*>;",
            "Lcom/google/protobuf/MapFieldSchema;",
            ")",
            "Lcom/google/protobuf/MessageSchema<",
            "TT;>;"
        }
    .end annotation

    .line 258
    .local p3, "unknownFieldSchema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<**>;"
    .local p4, "extensionSchema":Lcom/google/protobuf/ExtensionSchema;, "Lcom/google/protobuf/ExtensionSchema<*>;"
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getStringInfo()Ljava/lang/String;

    move-result-object v0

    .line 259
    .local v0, "info":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 260
    .local v1, "length":I
    const/4 v2, 0x0

    .line 262
    .local v2, "i":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .local v3, "i":I
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 263
    .local v2, "next":I
    const v4, 0xd800

    if-lt v2, v4, :cond_1

    .line 264
    and-int/lit16 v5, v2, 0x1fff

    .line 265
    .local v5, "result":I
    const/16 v6, 0xd

    .line 266
    .local v6, "shift":I
    :goto_0
    add-int/lit8 v7, v3, 0x1

    .end local v3    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move v2, v3

    if-lt v3, v4, :cond_0

    .line 267
    and-int/lit16 v3, v2, 0x1fff

    shl-int/2addr v3, v6

    or-int/2addr v5, v3

    .line 268
    add-int/lit8 v6, v6, 0xd

    move v3, v7

    goto :goto_0

    .line 270
    :cond_0
    shl-int v3, v2, v6

    or-int v2, v5, v3

    move v3, v7

    .line 272
    .end local v5    # "result":I
    .end local v6    # "shift":I
    .end local v7    # "i":I
    .restart local v3    # "i":I
    :cond_1
    move v5, v2

    .line 274
    .local v5, "unusedFlags":I
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "i":I
    .local v6, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 275
    if-lt v2, v4, :cond_3

    .line 276
    and-int/lit16 v3, v2, 0x1fff

    .line 277
    .local v3, "result":I
    const/16 v7, 0xd

    .line 278
    .local v7, "shift":I
    :goto_1
    add-int/lit8 v8, v6, 0x1

    .end local v6    # "i":I
    .local v8, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v2, v6

    if-lt v6, v4, :cond_2

    .line 279
    and-int/lit16 v6, v2, 0x1fff

    shl-int/2addr v6, v7

    or-int/2addr v3, v6

    .line 280
    add-int/lit8 v7, v7, 0xd

    move v6, v8

    goto :goto_1

    .line 282
    :cond_2
    shl-int v6, v2, v7

    or-int v2, v3, v6

    move v6, v8

    .line 284
    .end local v3    # "result":I
    .end local v7    # "shift":I
    .end local v8    # "i":I
    .restart local v6    # "i":I
    :cond_3
    move v3, v2

    .line 295
    .local v3, "fieldCount":I
    if-nez v3, :cond_4

    .line 296
    const/4 v7, 0x0

    .line 297
    .local v7, "oneofCount":I
    const/4 v8, 0x0

    .line 298
    .local v8, "hasBitsCount":I
    const/4 v9, 0x0

    .line 299
    .local v9, "minFieldNumber":I
    const/4 v10, 0x0

    .line 300
    .local v10, "maxFieldNumber":I
    const/4 v11, 0x0

    .line 301
    .local v11, "numEntries":I
    const/4 v12, 0x0

    .line 302
    .local v12, "mapFieldCount":I
    const/4 v13, 0x0

    .line 303
    .local v13, "checkInitialized":I
    sget-object v14, Lcom/google/protobuf/MessageSchema;->EMPTY_INT_ARRAY:[I

    .line 304
    .local v14, "intArray":[I
    const/4 v15, 0x0

    move/from16 v24, v11

    move/from16 v25, v12

    move/from16 v17, v13

    move v12, v9

    move v13, v10

    move-object/from16 v16, v14

    .local v15, "objectsPosition":I
    goto/16 :goto_a

    .line 306
    .end local v7    # "oneofCount":I
    .end local v8    # "hasBitsCount":I
    .end local v9    # "minFieldNumber":I
    .end local v10    # "maxFieldNumber":I
    .end local v11    # "numEntries":I
    .end local v12    # "mapFieldCount":I
    .end local v13    # "checkInitialized":I
    .end local v14    # "intArray":[I
    .end local v15    # "objectsPosition":I
    :cond_4
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "i":I
    .local v7, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 307
    if-lt v2, v4, :cond_6

    .line 308
    and-int/lit16 v6, v2, 0x1fff

    .line 309
    .local v6, "result":I
    const/16 v8, 0xd

    .line 310
    .local v8, "shift":I
    :goto_2
    add-int/lit8 v9, v7, 0x1

    .end local v7    # "i":I
    .local v9, "i":I
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v2, v7

    if-lt v7, v4, :cond_5

    .line 311
    and-int/lit16 v7, v2, 0x1fff

    shl-int/2addr v7, v8

    or-int/2addr v6, v7

    .line 312
    add-int/lit8 v8, v8, 0xd

    move v7, v9

    goto :goto_2

    .line 314
    :cond_5
    shl-int v7, v2, v8

    or-int v2, v6, v7

    move v7, v9

    .line 316
    .end local v6    # "result":I
    .end local v8    # "shift":I
    .end local v9    # "i":I
    .restart local v7    # "i":I
    :cond_6
    move v6, v2

    .line 318
    .local v6, "oneofCount":I
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "i":I
    .local v8, "i":I
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 319
    if-lt v2, v4, :cond_8

    .line 320
    and-int/lit16 v7, v2, 0x1fff

    .line 321
    .local v7, "result":I
    const/16 v9, 0xd

    .line 322
    .local v9, "shift":I
    :goto_3
    add-int/lit8 v10, v8, 0x1

    .end local v8    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    move v2, v8

    if-lt v8, v4, :cond_7

    .line 323
    and-int/lit16 v8, v2, 0x1fff

    shl-int/2addr v8, v9

    or-int/2addr v7, v8

    .line 324
    add-int/lit8 v9, v9, 0xd

    move v8, v10

    goto :goto_3

    .line 326
    :cond_7
    shl-int v8, v2, v9

    or-int v2, v7, v8

    move v8, v10

    .line 328
    .end local v7    # "result":I
    .end local v9    # "shift":I
    .end local v10    # "i":I
    .restart local v8    # "i":I
    :cond_8
    move v7, v2

    .line 330
    .local v7, "hasBitsCount":I
    add-int/lit8 v9, v8, 0x1

    .end local v8    # "i":I
    .local v9, "i":I
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 331
    if-lt v2, v4, :cond_a

    .line 332
    and-int/lit16 v8, v2, 0x1fff

    .line 333
    .local v8, "result":I
    const/16 v10, 0xd

    .line 334
    .local v10, "shift":I
    :goto_4
    add-int/lit8 v11, v9, 0x1

    .end local v9    # "i":I
    .local v11, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move v2, v9

    if-lt v9, v4, :cond_9

    .line 335
    and-int/lit16 v9, v2, 0x1fff

    shl-int/2addr v9, v10

    or-int/2addr v8, v9

    .line 336
    add-int/lit8 v10, v10, 0xd

    move v9, v11

    goto :goto_4

    .line 338
    :cond_9
    shl-int v9, v2, v10

    or-int v2, v8, v9

    move v9, v11

    .line 340
    .end local v8    # "result":I
    .end local v10    # "shift":I
    .end local v11    # "i":I
    .restart local v9    # "i":I
    :cond_a
    move v8, v2

    .line 342
    .local v8, "minFieldNumber":I
    add-int/lit8 v10, v9, 0x1

    .end local v9    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 343
    if-lt v2, v4, :cond_c

    .line 344
    and-int/lit16 v9, v2, 0x1fff

    .line 345
    .local v9, "result":I
    const/16 v11, 0xd

    .line 346
    .local v11, "shift":I
    :goto_5
    add-int/lit8 v12, v10, 0x1

    .end local v10    # "i":I
    .local v12, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move v2, v10

    if-lt v10, v4, :cond_b

    .line 347
    and-int/lit16 v10, v2, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    .line 348
    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_5

    .line 350
    :cond_b
    shl-int v10, v2, v11

    or-int v2, v9, v10

    move v10, v12

    .line 352
    .end local v9    # "result":I
    .end local v11    # "shift":I
    .end local v12    # "i":I
    .restart local v10    # "i":I
    :cond_c
    move v9, v2

    .line 354
    .local v9, "maxFieldNumber":I
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "i":I
    .local v11, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 355
    if-lt v2, v4, :cond_e

    .line 356
    and-int/lit16 v10, v2, 0x1fff

    .line 357
    .local v10, "result":I
    const/16 v12, 0xd

    .line 358
    .local v12, "shift":I
    :goto_6
    add-int/lit8 v13, v11, 0x1

    .end local v11    # "i":I
    .local v13, "i":I
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    move v2, v11

    if-lt v11, v4, :cond_d

    .line 359
    and-int/lit16 v11, v2, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    .line 360
    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_6

    .line 362
    :cond_d
    shl-int v11, v2, v12

    or-int v2, v10, v11

    move v11, v13

    .line 364
    .end local v10    # "result":I
    .end local v12    # "shift":I
    .end local v13    # "i":I
    .restart local v11    # "i":I
    :cond_e
    move v10, v2

    .line 366
    .local v10, "numEntries":I
    add-int/lit8 v12, v11, 0x1

    .end local v11    # "i":I
    .local v12, "i":I
    invoke-virtual {v0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 367
    if-lt v2, v4, :cond_10

    .line 368
    and-int/lit16 v11, v2, 0x1fff

    .line 369
    .local v11, "result":I
    const/16 v13, 0xd

    .line 370
    .local v13, "shift":I
    :goto_7
    add-int/lit8 v14, v12, 0x1

    .end local v12    # "i":I
    .local v14, "i":I
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    move v2, v12

    if-lt v12, v4, :cond_f

    .line 371
    and-int/lit16 v12, v2, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    .line 372
    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_7

    .line 374
    :cond_f
    shl-int v12, v2, v13

    or-int v2, v11, v12

    move v12, v14

    .line 376
    .end local v11    # "result":I
    .end local v13    # "shift":I
    .end local v14    # "i":I
    .restart local v12    # "i":I
    :cond_10
    move v11, v2

    .line 378
    .local v11, "mapFieldCount":I
    add-int/lit8 v13, v12, 0x1

    .end local v12    # "i":I
    .local v13, "i":I
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 379
    if-lt v2, v4, :cond_12

    .line 380
    and-int/lit16 v12, v2, 0x1fff

    .line 381
    .local v12, "result":I
    const/16 v14, 0xd

    .line 382
    .local v14, "shift":I
    :goto_8
    add-int/lit8 v15, v13, 0x1

    .end local v13    # "i":I
    .local v15, "i":I
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    move v2, v13

    if-lt v13, v4, :cond_11

    .line 383
    and-int/lit16 v13, v2, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    .line 384
    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_8

    .line 386
    :cond_11
    shl-int v13, v2, v14

    or-int v2, v12, v13

    move v13, v15

    .line 391
    .end local v12    # "result":I
    .end local v14    # "shift":I
    .end local v15    # "i":I
    .restart local v13    # "i":I
    :cond_12
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "i":I
    .local v12, "i":I
    invoke-virtual {v0, v13}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 392
    if-lt v2, v4, :cond_14

    .line 393
    and-int/lit16 v13, v2, 0x1fff

    .line 394
    .local v13, "result":I
    const/16 v14, 0xd

    .line 395
    .restart local v14    # "shift":I
    :goto_9
    add-int/lit8 v15, v12, 0x1

    .end local v12    # "i":I
    .restart local v15    # "i":I
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    move v2, v12

    if-lt v12, v4, :cond_13

    .line 396
    and-int/lit16 v12, v2, 0x1fff

    shl-int/2addr v12, v14

    or-int/2addr v13, v12

    .line 397
    add-int/lit8 v14, v14, 0xd

    move v12, v15

    goto :goto_9

    .line 399
    :cond_13
    shl-int v12, v2, v14

    or-int v2, v13, v12

    move v12, v15

    .line 401
    .end local v13    # "result":I
    .end local v14    # "shift":I
    .end local v15    # "i":I
    .restart local v12    # "i":I
    :cond_14
    move v13, v2

    .line 402
    .local v13, "checkInitialized":I
    add-int v14, v13, v11

    add-int/2addr v14, v6

    new-array v14, v14, [I

    .line 404
    .local v14, "intArray":[I
    mul-int/lit8 v15, v6, 0x2

    add-int/2addr v15, v7

    move/from16 v16, v7

    move v7, v6

    move v6, v12

    move v12, v8

    move/from16 v8, v16

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v17, v13

    move v13, v9

    move-object/from16 v16, v14

    .line 407
    .end local v9    # "maxFieldNumber":I
    .end local v10    # "numEntries":I
    .end local v11    # "mapFieldCount":I
    .end local v14    # "intArray":[I
    .local v6, "i":I
    .local v7, "oneofCount":I
    .local v8, "hasBitsCount":I
    .local v12, "minFieldNumber":I
    .local v13, "maxFieldNumber":I
    .local v15, "objectsPosition":I
    .local v16, "intArray":[I
    .local v17, "checkInitialized":I
    .local v24, "numEntries":I
    .local v25, "mapFieldCount":I
    :goto_a
    sget-object v9, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 408
    .local v9, "unsafe":Lsun/misc/Unsafe;
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getObjects()[Ljava/lang/Object;

    move-result-object v26

    .line 409
    .local v26, "messageInfoObjects":[Ljava/lang/Object;
    const/4 v10, 0x0

    .line 410
    .local v10, "checkInitializedPosition":I
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    .line 411
    .local v11, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    mul-int/lit8 v14, v24, 0x3

    new-array v14, v14, [I

    .line 412
    .local v14, "buffer":[I
    mul-int/lit8 v4, v24, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    .line 414
    .local v4, "objects":[Ljava/lang/Object;
    move/from16 v19, v17

    .line 415
    .local v19, "mapFieldIndex":I
    add-int v20, v17, v25

    .line 417
    .local v20, "oneofFieldIndex":I
    const/16 v21, 0x0

    move/from16 v27, v10

    move/from16 v28, v15

    move/from16 v29, v19

    move/from16 v30, v20

    move/from16 v31, v21

    .line 418
    .end local v10    # "checkInitializedPosition":I
    .end local v15    # "objectsPosition":I
    .end local v19    # "mapFieldIndex":I
    .end local v20    # "oneofFieldIndex":I
    .local v27, "checkInitializedPosition":I
    .local v28, "objectsPosition":I
    .local v29, "mapFieldIndex":I
    .local v30, "oneofFieldIndex":I
    .local v31, "bufferIndex":I
    :goto_b
    if-ge v6, v1, :cond_35

    .line 423
    add-int/lit8 v10, v6, 0x1

    .end local v6    # "i":I
    .local v10, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 424
    const v6, 0xd800

    if-lt v2, v6, :cond_16

    .line 425
    and-int/lit16 v6, v2, 0x1fff

    .line 426
    .local v6, "result":I
    const/16 v15, 0xd

    .line 427
    .local v15, "shift":I
    :goto_c
    add-int/lit8 v19, v10, 0x1

    .end local v10    # "i":I
    .local v19, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    move v2, v10

    move/from16 v32, v1

    const v1, 0xd800

    .end local v1    # "length":I
    .local v32, "length":I
    if-lt v10, v1, :cond_15

    .line 428
    and-int/lit16 v1, v2, 0x1fff

    shl-int/2addr v1, v15

    or-int/2addr v6, v1

    .line 429
    add-int/lit8 v15, v15, 0xd

    move/from16 v10, v19

    move/from16 v1, v32

    goto :goto_c

    .line 431
    :cond_15
    shl-int v1, v2, v15

    or-int v2, v6, v1

    move/from16 v10, v19

    goto :goto_d

    .line 424
    .end local v6    # "result":I
    .end local v15    # "shift":I
    .end local v19    # "i":I
    .end local v32    # "length":I
    .restart local v1    # "length":I
    .restart local v10    # "i":I
    :cond_16
    move/from16 v32, v1

    .line 433
    .end local v1    # "length":I
    .restart local v32    # "length":I
    :goto_d
    move v1, v2

    .line 435
    .local v1, "fieldNumber":I
    add-int/lit8 v6, v10, 0x1

    .end local v10    # "i":I
    .local v6, "i":I
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 436
    const v10, 0xd800

    if-lt v2, v10, :cond_18

    .line 437
    and-int/lit16 v10, v2, 0x1fff

    .line 438
    .local v10, "result":I
    const/16 v15, 0xd

    .line 439
    .restart local v15    # "shift":I
    :goto_e
    add-int/lit8 v19, v6, 0x1

    .end local v6    # "i":I
    .restart local v19    # "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v2, v6

    move/from16 v20, v1

    const v1, 0xd800

    .end local v1    # "fieldNumber":I
    .local v20, "fieldNumber":I
    if-lt v6, v1, :cond_17

    .line 440
    and-int/lit16 v1, v2, 0x1fff

    shl-int/2addr v1, v15

    or-int/2addr v10, v1

    .line 441
    add-int/lit8 v15, v15, 0xd

    move/from16 v6, v19

    move/from16 v1, v20

    goto :goto_e

    .line 443
    :cond_17
    shl-int v1, v2, v15

    or-int v2, v10, v1

    move/from16 v6, v19

    goto :goto_f

    .line 436
    .end local v10    # "result":I
    .end local v15    # "shift":I
    .end local v19    # "i":I
    .end local v20    # "fieldNumber":I
    .restart local v1    # "fieldNumber":I
    .restart local v6    # "i":I
    :cond_18
    move/from16 v20, v1

    .line 445
    .end local v1    # "fieldNumber":I
    .restart local v20    # "fieldNumber":I
    :goto_f
    move v1, v2

    .line 446
    .local v1, "fieldTypeWithExtraBits":I
    and-int/lit16 v10, v1, 0xff

    .line 448
    .local v10, "fieldType":I
    and-int/lit16 v15, v1, 0x400

    if-eqz v15, :cond_19

    .line 449
    add-int/lit8 v15, v27, 0x1

    .end local v27    # "checkInitializedPosition":I
    .local v15, "checkInitializedPosition":I
    aput v31, v16, v27

    move/from16 v27, v15

    .line 457
    .end local v15    # "checkInitializedPosition":I
    .restart local v27    # "checkInitializedPosition":I
    :cond_19
    const/16 v23, 0x0

    const/16 v33, 0x1

    const/16 v15, 0x33

    if-lt v10, v15, :cond_23

    .line 458
    add-int/lit8 v15, v6, 0x1

    .end local v6    # "i":I
    .local v15, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 459
    const v6, 0xd800

    if-lt v2, v6, :cond_1b

    .line 460
    and-int/lit16 v6, v2, 0x1fff

    .line 461
    .local v6, "result":I
    const/16 v22, 0xd

    .line 462
    .local v22, "shift":I
    :goto_10
    add-int/lit8 v35, v15, 0x1

    .end local v15    # "i":I
    .local v35, "i":I
    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    move v2, v15

    move/from16 v36, v3

    const v3, 0xd800

    .end local v3    # "fieldCount":I
    .local v36, "fieldCount":I
    if-lt v15, v3, :cond_1a

    .line 463
    and-int/lit16 v3, v2, 0x1fff

    shl-int v3, v3, v22

    or-int/2addr v6, v3

    .line 464
    add-int/lit8 v22, v22, 0xd

    move/from16 v15, v35

    move/from16 v3, v36

    goto :goto_10

    .line 466
    :cond_1a
    shl-int v3, v2, v22

    or-int v2, v6, v3

    move/from16 v15, v35

    goto :goto_11

    .line 459
    .end local v6    # "result":I
    .end local v22    # "shift":I
    .end local v35    # "i":I
    .end local v36    # "fieldCount":I
    .restart local v3    # "fieldCount":I
    .restart local v15    # "i":I
    :cond_1b
    move/from16 v36, v3

    .line 468
    .end local v3    # "fieldCount":I
    .restart local v36    # "fieldCount":I
    :goto_11
    move v3, v2

    .line 470
    .local v3, "oneofIndex":I
    add-int/lit8 v6, v10, -0x33

    .line 471
    .local v6, "oneofFieldType":I
    move/from16 v22, v2

    const/16 v2, 0x9

    .end local v2    # "next":I
    .local v22, "next":I
    if-eq v6, v2, :cond_1f

    const/16 v2, 0x11

    if-ne v6, v2, :cond_1c

    move/from16 v19, v3

    goto :goto_12

    .line 474
    :cond_1c
    const/16 v2, 0xc

    if-ne v6, v2, :cond_1e

    .line 477
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v2

    move/from16 v19, v3

    .end local v3    # "oneofIndex":I
    .local v19, "oneofIndex":I
    sget-object v3, Lcom/google/protobuf/ProtoSyntax;->PROTO2:Lcom/google/protobuf/ProtoSyntax;

    invoke-virtual {v2, v3}, Lcom/google/protobuf/ProtoSyntax;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    and-int/lit16 v2, v1, 0x800

    if-eqz v2, :cond_20

    .line 479
    :cond_1d
    div-int/lit8 v2, v31, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v21, v26, v28

    aput-object v21, v4, v2

    move/from16 v28, v3

    goto :goto_13

    .line 474
    .end local v19    # "oneofIndex":I
    .local v3, "oneofIndex":I
    .restart local v28    # "objectsPosition":I
    :cond_1e
    move/from16 v19, v3

    .end local v3    # "oneofIndex":I
    .restart local v19    # "oneofIndex":I
    goto :goto_13

    .line 471
    .end local v19    # "oneofIndex":I
    .restart local v3    # "oneofIndex":I
    :cond_1f
    move/from16 v19, v3

    .line 473
    .end local v3    # "oneofIndex":I
    .restart local v19    # "oneofIndex":I
    :goto_12
    div-int/lit8 v2, v31, 0x3

    mul-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v21, v26, v28

    aput-object v21, v4, v2

    move/from16 v28, v3

    .line 484
    .end local v3    # "objectsPosition":I
    .restart local v28    # "objectsPosition":I
    :cond_20
    :goto_13
    mul-int/lit8 v3, v19, 0x2

    .line 485
    .local v3, "index":I
    aget-object v2, v26, v3

    .line 486
    .local v2, "o":Ljava/lang/Object;
    move/from16 v21, v3

    .end local v3    # "index":I
    .local v21, "index":I
    instance-of v3, v2, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_21

    .line 487
    move-object v3, v2

    check-cast v3, Ljava/lang/reflect/Field;

    .local v3, "oneofField":Ljava/lang/reflect/Field;
    goto :goto_14

    .line 489
    .end local v3    # "oneofField":Ljava/lang/reflect/Field;
    :cond_21
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-static {v11, v3}, Lcom/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 494
    .restart local v3    # "oneofField":Ljava/lang/reflect/Field;
    aput-object v3, v26, v21

    .line 497
    add-int/lit8 v33, v30, 0x1

    .end local v30    # "oneofFieldIndex":I
    .local v33, "oneofFieldIndex":I
    aput v31, v16, v30

    move/from16 v30, v33

    .line 500
    .end local v33    # "oneofFieldIndex":I
    .restart local v30    # "oneofFieldIndex":I
    :goto_14
    move-object/from16 v37, v4

    move/from16 v35, v5

    .end local v4    # "objects":[Ljava/lang/Object;
    .end local v5    # "unusedFlags":I
    .local v35, "unusedFlags":I
    .local v37, "objects":[Ljava/lang/Object;
    invoke-virtual {v9, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 503
    .local v4, "fieldOffset":I
    add-int/lit8 v5, v21, 0x1

    .line 504
    .end local v21    # "index":I
    .local v5, "index":I
    aget-object v2, v26, v5

    .line 505
    move-object/from16 v21, v3

    .end local v3    # "oneofField":Ljava/lang/reflect/Field;
    .local v21, "oneofField":Ljava/lang/reflect/Field;
    instance-of v3, v2, Ljava/lang/reflect/Field;

    if-eqz v3, :cond_22

    .line 506
    move-object v3, v2

    check-cast v3, Ljava/lang/reflect/Field;

    .local v3, "oneofCaseField":Ljava/lang/reflect/Field;
    goto :goto_15

    .line 508
    .end local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    :cond_22
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-static {v11, v3}, Lcom/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 509
    .restart local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    aput-object v3, v26, v5

    .line 512
    :goto_15
    move/from16 v33, v4

    move/from16 v34, v5

    .end local v4    # "fieldOffset":I
    .end local v5    # "index":I
    .local v33, "fieldOffset":I
    .local v34, "index":I
    invoke-virtual {v9, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 513
    .local v4, "presenceFieldOffset":I
    const/4 v2, 0x0

    .line 514
    .end local v3    # "oneofCaseField":Ljava/lang/reflect/Field;
    .end local v6    # "oneofFieldType":I
    .end local v19    # "oneofIndex":I
    .end local v21    # "oneofField":Ljava/lang/reflect/Field;
    .end local v34    # "index":I
    .local v2, "presenceMaskShift":I
    move-object/from16 v34, v0

    move v0, v4

    move v6, v15

    move/from16 v5, v22

    move/from16 v4, v33

    goto/16 :goto_1e

    .line 515
    .end local v15    # "i":I
    .end local v22    # "next":I
    .end local v33    # "fieldOffset":I
    .end local v35    # "unusedFlags":I
    .end local v36    # "fieldCount":I
    .end local v37    # "objects":[Ljava/lang/Object;
    .local v2, "next":I
    .local v3, "fieldCount":I
    .local v4, "objects":[Ljava/lang/Object;
    .local v5, "unusedFlags":I
    .local v6, "i":I
    :cond_23
    move/from16 v36, v3

    move-object/from16 v37, v4

    move/from16 v35, v5

    .end local v3    # "fieldCount":I
    .end local v4    # "objects":[Ljava/lang/Object;
    .end local v5    # "unusedFlags":I
    .restart local v35    # "unusedFlags":I
    .restart local v36    # "fieldCount":I
    .restart local v37    # "objects":[Ljava/lang/Object;
    add-int/lit8 v3, v28, 0x1

    .end local v28    # "objectsPosition":I
    .local v3, "objectsPosition":I
    aget-object v4, v26, v28

    check-cast v4, Ljava/lang/String;

    invoke-static {v11, v4}, Lcom/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 516
    .local v4, "field":Ljava/lang/reflect/Field;
    const/16 v5, 0x9

    if-eq v10, v5, :cond_2b

    const/16 v5, 0x11

    if-ne v10, v5, :cond_24

    goto/16 :goto_18

    .line 518
    :cond_24
    const/16 v5, 0x1b

    if-eq v10, v5, :cond_2a

    const/16 v5, 0x31

    if-ne v10, v5, :cond_25

    goto :goto_17

    .line 521
    :cond_25
    const/16 v5, 0xc

    if-eq v10, v5, :cond_28

    const/16 v5, 0x1e

    if-eq v10, v5, :cond_28

    const/16 v5, 0x2c

    if-ne v10, v5, :cond_26

    goto :goto_16

    .line 530
    :cond_26
    const/16 v5, 0x32

    if-ne v10, v5, :cond_2c

    .line 531
    add-int/lit8 v5, v29, 0x1

    .end local v29    # "mapFieldIndex":I
    .local v5, "mapFieldIndex":I
    aput v31, v16, v29

    .line 532
    div-int/lit8 v15, v31, 0x3

    mul-int/lit8 v15, v15, 0x2

    add-int/lit8 v19, v3, 0x1

    .end local v3    # "objectsPosition":I
    .local v19, "objectsPosition":I
    aget-object v3, v26, v3

    aput-object v3, v37, v15

    .line 533
    and-int/lit16 v3, v1, 0x800

    if-eqz v3, :cond_27

    .line 534
    div-int/lit8 v3, v31, 0x3

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v15, v19, 0x1

    .end local v19    # "objectsPosition":I
    .local v15, "objectsPosition":I
    aget-object v19, v26, v19

    aput-object v19, v37, v3

    move/from16 v29, v5

    move v3, v15

    goto :goto_19

    .line 533
    .end local v15    # "objectsPosition":I
    .restart local v19    # "objectsPosition":I
    :cond_27
    move/from16 v29, v5

    move/from16 v3, v19

    goto :goto_19

    .line 526
    .end local v5    # "mapFieldIndex":I
    .end local v19    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    .restart local v29    # "mapFieldIndex":I
    :cond_28
    :goto_16
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v5

    sget-object v15, Lcom/google/protobuf/ProtoSyntax;->PROTO2:Lcom/google/protobuf/ProtoSyntax;

    if-eq v5, v15, :cond_29

    and-int/lit16 v5, v1, 0x800

    if-eqz v5, :cond_2c

    .line 528
    :cond_29
    div-int/lit8 v5, v31, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v15, v3, 0x1

    .end local v3    # "objectsPosition":I
    .restart local v15    # "objectsPosition":I
    aget-object v3, v26, v3

    aput-object v3, v37, v5

    move v3, v15

    goto :goto_19

    .line 520
    .end local v15    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    :cond_2a
    :goto_17
    div-int/lit8 v5, v31, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v15, v3, 0x1

    .end local v3    # "objectsPosition":I
    .restart local v15    # "objectsPosition":I
    aget-object v3, v26, v3

    aput-object v3, v37, v5

    move v3, v15

    goto :goto_19

    .line 517
    .end local v15    # "objectsPosition":I
    .restart local v3    # "objectsPosition":I
    :cond_2b
    :goto_18
    div-int/lit8 v5, v31, 0x3

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v15

    aput-object v15, v37, v5

    .line 538
    :cond_2c
    :goto_19
    move v5, v2

    move v15, v3

    .end local v2    # "next":I
    .end local v3    # "objectsPosition":I
    .local v5, "next":I
    .restart local v15    # "objectsPosition":I
    invoke-virtual {v9, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 539
    .local v2, "fieldOffset":I
    and-int/lit16 v3, v1, 0x1000

    if-eqz v3, :cond_2d

    goto :goto_1a

    :cond_2d
    move/from16 v33, v23

    .line 540
    .local v33, "hasHasBit":Z
    :goto_1a
    if-eqz v33, :cond_31

    const/16 v3, 0x11

    if-gt v10, v3, :cond_31

    .line 541
    add-int/lit8 v3, v6, 0x1

    .end local v6    # "i":I
    .local v3, "i":I
    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 542
    const v6, 0xd800

    if-lt v5, v6, :cond_2f

    .line 543
    and-int/lit16 v6, v5, 0x1fff

    .line 544
    .local v6, "result":I
    const/16 v19, 0xd

    .line 545
    .local v19, "shift":I
    :goto_1b
    add-int/lit8 v21, v3, 0x1

    .end local v3    # "i":I
    .local v21, "i":I
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    move v5, v3

    move-object/from16 v34, v0

    const v0, 0xd800

    .end local v0    # "info":Ljava/lang/String;
    .local v34, "info":Ljava/lang/String;
    if-lt v3, v0, :cond_2e

    .line 546
    and-int/lit16 v3, v5, 0x1fff

    shl-int v3, v3, v19

    or-int/2addr v6, v3

    .line 547
    add-int/lit8 v19, v19, 0xd

    move/from16 v3, v21

    move-object/from16 v0, v34

    goto :goto_1b

    .line 549
    :cond_2e
    shl-int v3, v5, v19

    or-int v5, v6, v3

    move/from16 v3, v21

    goto :goto_1c

    .line 542
    .end local v6    # "result":I
    .end local v19    # "shift":I
    .end local v21    # "i":I
    .end local v34    # "info":Ljava/lang/String;
    .restart local v0    # "info":Ljava/lang/String;
    .restart local v3    # "i":I
    :cond_2f
    move-object/from16 v34, v0

    move v0, v6

    .line 551
    .end local v0    # "info":Ljava/lang/String;
    .restart local v34    # "info":Ljava/lang/String;
    :goto_1c
    move v6, v5

    .line 554
    .local v6, "hasBitsIndex":I
    mul-int/lit8 v18, v7, 0x2

    div-int/lit8 v19, v6, 0x20

    add-int v18, v18, v19

    .line 555
    .local v18, "index":I
    aget-object v0, v26, v18

    .line 556
    .local v0, "o":Ljava/lang/Object;
    move/from16 v21, v2

    .end local v2    # "fieldOffset":I
    .local v21, "fieldOffset":I
    instance-of v2, v0, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_30

    .line 557
    move-object v2, v0

    check-cast v2, Ljava/lang/reflect/Field;

    .local v2, "hasBitsField":Ljava/lang/reflect/Field;
    goto :goto_1d

    .line 559
    .end local v2    # "hasBitsField":Ljava/lang/reflect/Field;
    :cond_30
    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    invoke-static {v11, v2}, Lcom/google/protobuf/MessageSchema;->reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 560
    .restart local v2    # "hasBitsField":Ljava/lang/reflect/Field;
    aput-object v2, v26, v18

    .line 563
    :goto_1d
    move/from16 v28, v3

    move-object/from16 v22, v4

    .end local v3    # "i":I
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .local v22, "field":Ljava/lang/reflect/Field;
    .local v28, "i":I
    invoke-virtual {v9, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v4, v3

    .line 564
    .local v4, "presenceFieldOffset":I
    rem-int/lit8 v2, v6, 0x20

    .line 565
    .end local v0    # "o":Ljava/lang/Object;
    .end local v6    # "hasBitsIndex":I
    .end local v18    # "index":I
    .local v2, "presenceMaskShift":I
    move v0, v4

    move/from16 v4, v21

    move/from16 v6, v28

    move/from16 v28, v15

    goto :goto_1e

    .line 540
    .end local v21    # "fieldOffset":I
    .end local v22    # "field":Ljava/lang/reflect/Field;
    .end local v28    # "i":I
    .end local v34    # "info":Ljava/lang/String;
    .local v0, "info":Ljava/lang/String;
    .local v2, "fieldOffset":I
    .local v4, "field":Ljava/lang/reflect/Field;
    .local v6, "i":I
    :cond_31
    move-object/from16 v34, v0

    move/from16 v21, v2

    move-object/from16 v22, v4

    .line 566
    .end local v0    # "info":Ljava/lang/String;
    .end local v2    # "fieldOffset":I
    .end local v4    # "field":Ljava/lang/reflect/Field;
    .restart local v21    # "fieldOffset":I
    .restart local v22    # "field":Ljava/lang/reflect/Field;
    .restart local v34    # "info":Ljava/lang/String;
    const v4, 0xfffff

    .line 567
    .local v4, "presenceFieldOffset":I
    const/4 v2, 0x0

    move v0, v4

    move/from16 v28, v15

    move/from16 v4, v21

    .line 571
    .end local v15    # "objectsPosition":I
    .end local v21    # "fieldOffset":I
    .end local v22    # "field":Ljava/lang/reflect/Field;
    .end local v33    # "hasHasBit":Z
    .local v0, "presenceFieldOffset":I
    .local v2, "presenceMaskShift":I
    .local v4, "fieldOffset":I
    .local v28, "objectsPosition":I
    :goto_1e
    add-int/lit8 v3, v31, 0x1

    .end local v31    # "bufferIndex":I
    .local v3, "bufferIndex":I
    aput v20, v14, v31

    .line 572
    add-int/lit8 v15, v3, 0x1

    .line 573
    .end local v3    # "bufferIndex":I
    .local v15, "bufferIndex":I
    move/from16 v18, v0

    .end local v0    # "presenceFieldOffset":I
    .local v18, "presenceFieldOffset":I
    and-int/lit16 v0, v1, 0x200

    if-eqz v0, :cond_32

    const/high16 v0, 0x20000000

    goto :goto_1f

    :cond_32
    move/from16 v0, v23

    .line 574
    :goto_1f
    move/from16 v21, v0

    and-int/lit16 v0, v1, 0x100

    if-eqz v0, :cond_33

    const/high16 v0, 0x10000000

    goto :goto_20

    :cond_33
    move/from16 v0, v23

    :goto_20
    or-int v0, v21, v0

    .line 575
    move/from16 v21, v0

    and-int/lit16 v0, v1, 0x800

    if-eqz v0, :cond_34

    .line 576
    const/high16 v23, -0x80000000

    goto :goto_21

    .line 577
    :cond_34
    nop

    :goto_21
    or-int v0, v21, v23

    shl-int/lit8 v21, v10, 0x14

    or-int v0, v0, v21

    or-int/2addr v0, v4

    aput v0, v14, v3

    .line 580
    add-int/lit8 v31, v15, 0x1

    .end local v15    # "bufferIndex":I
    .restart local v31    # "bufferIndex":I
    shl-int/lit8 v0, v2, 0x14

    or-int v0, v0, v18

    aput v0, v14, v15

    .line 581
    .end local v1    # "fieldTypeWithExtraBits":I
    .end local v2    # "presenceMaskShift":I
    .end local v4    # "fieldOffset":I
    .end local v10    # "fieldType":I
    .end local v18    # "presenceFieldOffset":I
    .end local v20    # "fieldNumber":I
    move v2, v5

    move/from16 v1, v32

    move-object/from16 v0, v34

    move/from16 v5, v35

    move/from16 v3, v36

    move-object/from16 v4, v37

    goto/16 :goto_b

    .line 583
    .end local v32    # "length":I
    .end local v34    # "info":Ljava/lang/String;
    .end local v35    # "unusedFlags":I
    .end local v36    # "fieldCount":I
    .end local v37    # "objects":[Ljava/lang/Object;
    .local v0, "info":Ljava/lang/String;
    .local v1, "length":I
    .local v2, "next":I
    .local v3, "fieldCount":I
    .local v4, "objects":[Ljava/lang/Object;
    .local v5, "unusedFlags":I
    :cond_35
    move-object/from16 v34, v0

    move/from16 v32, v1

    move-object/from16 v37, v4

    .end local v0    # "info":Ljava/lang/String;
    .end local v1    # "length":I
    .end local v4    # "objects":[Ljava/lang/Object;
    .restart local v32    # "length":I
    .restart local v34    # "info":Ljava/lang/String;
    .restart local v37    # "objects":[Ljava/lang/Object;
    move-object v0, v9

    .end local v9    # "unsafe":Lsun/misc/Unsafe;
    .local v0, "unsafe":Lsun/misc/Unsafe;
    new-instance v9, Lcom/google/protobuf/MessageSchema;

    .line 588
    move-object v10, v14

    .end local v14    # "buffer":[I
    .local v10, "buffer":[I
    invoke-virtual/range {p0 .. p0}, Lcom/google/protobuf/RawMessageInfo;->getDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v14

    const/4 v15, 0x0

    add-int v18, v17, v25

    move-object/from16 v19, p1

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move-object v1, v11

    move-object/from16 v11, v37

    .end local v37    # "objects":[Ljava/lang/Object;
    .local v1, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local v11, "objects":[Ljava/lang/Object;
    invoke-direct/range {v9 .. v23}, Lcom/google/protobuf/MessageSchema;-><init>([I[Ljava/lang/Object;IILcom/google/protobuf/MessageLite;Z[IIILcom/google/protobuf/NewInstanceSchema;Lcom/google/protobuf/ListFieldSchema;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Lcom/google/protobuf/MapFieldSchema;)V

    .line 583
    return-object v9
.end method

.method private numberAt(I)I
    .locals 1
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 4600
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    aget v0, v0, p1

    return v0
.end method

.method private static offset(I)J
    .locals 2
    .param p0, "value"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 4628
    const v0, 0xfffff

    and-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0
.end method

.method private static oneofBooleanAt(Ljava/lang/Object;J)Z
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)Z"
        }
    .end annotation

    .line 4690
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static oneofDoubleAt(Ljava/lang/Object;J)D
    .locals 2
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)D"
        }
    .end annotation

    .line 4674
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method private static oneofFloatAt(Ljava/lang/Object;J)F
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)F"
        }
    .end annotation

    .line 4678
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method private static oneofIntAt(Ljava/lang/Object;J)I
    .locals 1
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)I"
        }
    .end annotation

    .line 4682
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private static oneofLongAt(Ljava/lang/Object;J)J
    .locals 2
    .param p1, "offset"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "offset"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;J)J"
        }
    .end annotation

    .line 4686
    .local p0, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private parseMapField(Ljava/lang/Object;[BIIIJLcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 13
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "bufferPosition"    # I
    .param p6, "fieldOffset"    # J
    .param p8, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "data",
            "position",
            "limit",
            "bufferPosition",
            "fieldOffset",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(TT;[BIIIJ",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3682
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-wide/from16 v7, p6

    sget-object v9, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3683
    .local v9, "unsafe":Lsun/misc/Unsafe;
    move/from16 v10, p5

    invoke-direct {p0, v10}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v11

    .line 3684
    .local v11, "mapDefaultEntry":Ljava/lang/Object;
    invoke-virtual {v9, p1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    .line 3685
    .local v1, "mapField":Ljava/lang/Object;
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v2, v1}, Lcom/google/protobuf/MapFieldSchema;->isImmutable(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3686
    move-object v2, v1

    .line 3687
    .local v2, "oldMapField":Ljava/lang/Object;
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v11}, Lcom/google/protobuf/MapFieldSchema;->newMapField(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 3688
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v3, v1, v2}, Lcom/google/protobuf/MapFieldSchema;->mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3689
    invoke-virtual {v9, p1, v7, v8, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v12, v1

    goto :goto_0

    .line 3685
    .end local v2    # "oldMapField":Ljava/lang/Object;
    :cond_0
    move-object v12, v1

    .line 3691
    .end local v1    # "mapField":Ljava/lang/Object;
    .local v12, "mapField":Ljava/lang/Object;
    :goto_0
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 3695
    invoke-interface {v1, v11}, Lcom/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$Metadata;

    move-result-object v4

    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 3696
    invoke-interface {v1, v12}, Lcom/google/protobuf/MapFieldSchema;->forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    .line 3691
    move-object v0, p0

    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/google/protobuf/MessageSchema;->decodeMapEntry([BIILcom/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v4

    return v4
.end method

.method private parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 20
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "tag"    # I
    .param p6, "number"    # I
    .param p7, "wireType"    # I
    .param p8, "typeAndOffset"    # I
    .param p9, "fieldType"    # I
    .param p10, "fieldOffset"    # J
    .param p12, "bufferPosition"    # I
    .param p13, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "data",
            "position",
            "limit",
            "tag",
            "number",
            "wireType",
            "typeAndOffset",
            "fieldType",
            "fieldOffset",
            "bufferPosition",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIIJI",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3714
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move-wide/from16 v12, p10

    move/from16 v14, p12

    sget-object v15, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3715
    .local v15, "unsafe":Lsun/misc/Unsafe;
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v3, v14, 0x2

    aget v2, v2, v3

    const v3, 0xfffff

    and-int/2addr v2, v3

    int-to-long v2, v2

    .line 3716
    .local v2, "oneofCaseOffset":J
    const/4 v4, 0x5

    const/4 v6, 0x2

    packed-switch p9, :pswitch_data_0

    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .local v8, "oneofCaseOffset":J
    goto/16 :goto_5

    .line 3833
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_0
    const/4 v4, 0x3

    if-ne v11, v4, :cond_0

    .line 3834
    move-wide v3, v2

    .end local v2    # "oneofCaseOffset":J
    .local v3, "oneofCaseOffset":J
    invoke-direct {v0, v1, v10, v14}, Lcom/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3835
    .local v2, "current":Ljava/lang/Object;
    and-int/lit8 v5, v9, -0x8

    or-int/lit8 v7, v5, 0x4

    .line 3836
    .local v7, "endTag":I
    nop

    .line 3839
    move-wide v4, v3

    .end local v3    # "oneofCaseOffset":J
    .local v4, "oneofCaseOffset":J
    invoke-direct {v0, v14}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3837
    move/from16 v6, p4

    move-object/from16 v8, p13

    move-wide/from16 v16, v4

    move-object/from16 v4, p2

    move/from16 v5, p3

    .end local v4    # "oneofCaseOffset":J
    .local v16, "oneofCaseOffset":J
    invoke-static/range {v2 .. v8}, Lcom/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/google/protobuf/Schema;[BIIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3845
    move v5, v7

    move-object v7, v8

    .end local v7    # "endTag":I
    .end local p3    # "position":I
    .local v3, "position":I
    .local v5, "endTag":I
    invoke-direct {v0, v1, v10, v14, v2}, Lcom/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3846
    .end local v2    # "current":Ljava/lang/Object;
    .end local v5    # "endTag":I
    move-object v2, v4

    move-wide/from16 v8, v16

    goto/16 :goto_5

    .line 3833
    .end local v3    # "position":I
    .end local v16    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_0
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    move-object v2, v4

    move v3, v5

    move-wide/from16 v8, v16

    goto/16 :goto_5

    .line 3826
    .end local v16    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_1
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    if-nez v11, :cond_1

    .line 3827
    invoke-static {v4, v5, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3828
    .end local p3    # "position":I
    .local v2, "position":I
    iget-wide v5, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v5, v6}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v15, v1, v12, v13, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3829
    move-wide/from16 v5, v16

    .end local v16    # "oneofCaseOffset":J
    .local v5, "oneofCaseOffset":J
    invoke-virtual {v15, v1, v5, v6, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v3, v2

    move-object v2, v4

    move-wide v8, v5

    goto/16 :goto_5

    .line 3826
    .end local v2    # "position":I
    .end local v5    # "oneofCaseOffset":J
    .restart local v16    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_1
    move-wide/from16 v2, v16

    .end local v16    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3819
    :pswitch_2
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-nez v11, :cond_2

    .line 3820
    invoke-static {v4, v5, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3821
    .end local p3    # "position":I
    .local v5, "position":I
    iget v6, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v6}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v15, v1, v12, v13, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3822
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3819
    .end local v5    # "position":I
    .restart local p3    # "position":I
    :cond_2
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3805
    :pswitch_3
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-nez v11, :cond_5

    .line 3806
    invoke-static {v4, v5, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3807
    .end local p3    # "position":I
    .restart local v5    # "position":I
    iget v6, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3808
    .local v6, "enumValue":I
    invoke-direct {v0, v14}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v8

    .line 3809
    .local v8, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    if-eqz v8, :cond_4

    invoke-interface {v8, v6}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v16

    if-eqz v16, :cond_3

    move/from16 p3, v5

    move-object/from16 v16, v8

    goto :goto_0

    .line 3814
    :cond_3
    move/from16 p3, v5

    .end local v5    # "position":I
    .restart local p3    # "position":I
    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v5

    move-object/from16 v16, v8

    .end local v8    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .local v16, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    int-to-long v7, v6

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v5, v9, v7}, Lcom/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    goto :goto_1

    .line 3809
    .end local v16    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .end local p3    # "position":I
    .restart local v5    # "position":I
    .restart local v8    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    :cond_4
    move/from16 p3, v5

    move-object/from16 v16, v8

    .line 3810
    .end local v5    # "position":I
    .end local v8    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .restart local v16    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .restart local p3    # "position":I
    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3811
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3816
    .end local v6    # "enumValue":I
    .end local v16    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    :goto_1
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move/from16 v3, p3

    goto/16 :goto_5

    .line 3805
    :cond_5
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3798
    :pswitch_4
    move-object/from16 v4, p2

    move/from16 v5, p3

    if-ne v11, v6, :cond_6

    .line 3799
    move-object/from16 v7, p13

    invoke-static {v4, v5, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v5

    .line 3800
    .end local p3    # "position":I
    .restart local v5    # "position":I
    iget-object v6, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v15, v1, v12, v13, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3801
    invoke-virtual {v15, v1, v2, v3, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3798
    .end local v5    # "position":I
    .restart local p3    # "position":I
    :cond_6
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    goto/16 :goto_5

    .line 3789
    :pswitch_5
    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v7, p13

    if-ne v11, v6, :cond_7

    .line 3790
    move-wide/from16 v16, v2

    .end local v2    # "oneofCaseOffset":J
    .local v16, "oneofCaseOffset":J
    invoke-direct {v0, v1, v10, v14}, Lcom/google/protobuf/MessageSchema;->mutableOneofMessageFieldForMerge(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v2

    .line 3791
    .local v2, "current":Ljava/lang/Object;
    nop

    .line 3793
    invoke-direct {v0, v14}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 3792
    move/from16 v6, p4

    move-wide/from16 v8, v16

    .end local v16    # "oneofCaseOffset":J
    .local v8, "oneofCaseOffset":J
    invoke-static/range {v2 .. v7}, Lcom/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/google/protobuf/Schema;[BIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3794
    move-object/from16 v19, v4

    move-object v4, v2

    move-object/from16 v2, v19

    .end local v2    # "current":Ljava/lang/Object;
    .end local p3    # "position":I
    .restart local v3    # "position":I
    .local v4, "current":Ljava/lang/Object;
    invoke-direct {v0, v1, v10, v14, v4}, Lcom/google/protobuf/MessageSchema;->storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V

    .line 3795
    .end local v4    # "current":Ljava/lang/Object;
    goto/16 :goto_5

    .line 3789
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .local v2, "oneofCaseOffset":J
    .restart local p3    # "position":I
    :cond_7
    move-wide v8, v2

    move-object v2, v4

    move v3, v5

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    goto/16 :goto_5

    .line 3771
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    :pswitch_6
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v6, :cond_c

    .line 3772
    invoke-static {v2, v3, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3773
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget v4, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 3774
    .local v4, "length":I
    if-nez v4, :cond_8

    .line 3775
    const-string v5, ""

    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_3

    .line 3777
    :cond_8
    const/high16 v5, 0x20000000

    and-int v5, p8, v5

    if-eqz v5, :cond_a

    add-int v5, v3, v4

    .line 3778
    invoke-static {v2, v3, v5}, Lcom/google/protobuf/Utf8;->isValidUtf8([BII)Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_2

    .line 3779
    :cond_9
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v5

    throw v5

    .line 3781
    :cond_a
    :goto_2
    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v2, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 3782
    .local v5, "value":Ljava/lang/String;
    invoke-virtual {v15, v1, v12, v13, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3783
    add-int/2addr v3, v4

    .line 3785
    .end local v5    # "value":Ljava/lang/String;
    :goto_3
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3786
    .end local v4    # "length":I
    goto/16 :goto_5

    .line 3764
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_7
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_c

    .line 3765
    invoke-static {v2, v3, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3766
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget-wide v5, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v17, 0x0

    cmp-long v4, v5, v17

    if-eqz v4, :cond_b

    const/4 v5, 0x1

    goto :goto_4

    :cond_b
    const/4 v5, 0x0

    :goto_4
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3767
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_5

    .line 3757
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_8
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v4, :cond_c

    .line 3758
    invoke-static/range {p2 .. p3}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3759
    add-int/lit8 v3, v3, 0x4

    .line 3760
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_5

    .line 3749
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_9
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    const/4 v4, 0x1

    if-ne v11, v4, :cond_c

    .line 3750
    invoke-static/range {p2 .. p3}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3751
    add-int/lit8 v3, v3, 0x8

    .line 3752
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_5

    .line 3741
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_a
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_c

    .line 3742
    invoke-static {v2, v3, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3743
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget v4, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3744
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_5

    .line 3733
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_b
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-nez v11, :cond_c

    .line 3734
    invoke-static {v2, v3, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3735
    .end local p3    # "position":I
    .restart local v3    # "position":I
    iget-wide v4, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3736
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_5

    .line 3725
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_c
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    if-ne v11, v4, :cond_c

    .line 3726
    invoke-static/range {p2 .. p3}, Lcom/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3727
    add-int/lit8 v3, v3, 0x4

    .line 3728
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_5

    .line 3718
    .end local v3    # "position":I
    .end local v8    # "oneofCaseOffset":J
    .restart local v2    # "oneofCaseOffset":J
    .restart local p3    # "position":I
    :pswitch_d
    move-object/from16 v7, p13

    move-wide v8, v2

    move-object/from16 v2, p2

    move/from16 v3, p3

    .end local v2    # "oneofCaseOffset":J
    .restart local v8    # "oneofCaseOffset":J
    const/4 v4, 0x1

    if-ne v11, v4, :cond_c

    .line 3719
    invoke-static/range {p2 .. p3}, Lcom/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v15, v1, v12, v13, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3720
    add-int/lit8 v3, v3, 0x8

    .line 3721
    .end local p3    # "position":I
    .restart local v3    # "position":I
    invoke-virtual {v15, v1, v8, v9, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3851
    :cond_c
    :goto_5
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x33
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_a
        :pswitch_3
        :pswitch_8
        :pswitch_9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 13
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "tag"    # I
    .param p6, "number"    # I
    .param p7, "wireType"    # I
    .param p8, "bufferPosition"    # I
    .param p9, "typeAndOffset"    # J
    .param p11, "fieldType"    # I
    .param p12, "fieldOffset"    # J
    .param p14, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "data",
            "position",
            "limit",
            "tag",
            "number",
            "wireType",
            "bufferPosition",
            "typeAndOffset",
            "fieldType",
            "fieldOffset",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIIIIIIJIJ",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3523
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move/from16 v8, p7

    move/from16 v9, p8

    move-wide/from16 v10, p12

    sget-object v1, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v1, p1, v10, v11}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/Internal$ProtobufList;

    .line 3524
    .local v1, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-interface {v1}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v2

    if-nez v2, :cond_0

    .line 3525
    invoke-interface {v1}, Lcom/google/protobuf/Internal$ProtobufList;->size()I

    move-result v2

    .line 3526
    .local v2, "size":I
    mul-int/lit8 v3, v2, 0x2

    invoke-interface {v1, v3}, Lcom/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v1

    .line 3527
    sget-object v3, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v3, p1, v10, v11, v1}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v4, v1

    goto :goto_0

    .line 3524
    .end local v2    # "size":I
    :cond_0
    move-object v4, v1

    .line 3529
    .end local v1    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v4, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    :goto_0
    const/4 v1, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x2

    packed-switch p11, :pswitch_data_0

    goto/16 :goto_2

    .line 3655
    :pswitch_0
    const/4 v1, 0x3

    if-ne v8, v1, :cond_1

    .line 3656
    nop

    .line 3658
    invoke-direct {p0, v9}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v1

    .line 3657
    move-object v3, p2

    move/from16 v5, p4

    move/from16 v2, p5

    move-object/from16 v7, p14

    move-object v6, v4

    move/from16 v4, p3

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v7}, Lcom/google/protobuf/ArrayDecoders;->decodeGroupList(Lcom/google/protobuf/Schema;I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move-object v2, v3

    move-object v5, v7

    move v2, v1

    move-object v4, v6

    .end local v6    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v1, "position":I
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_3

    .line 3655
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_1
    move-object v2, p2

    move/from16 v1, p3

    move-object/from16 v5, p14

    goto/16 :goto_2

    .line 3648
    :pswitch_1
    move-object v2, p2

    move/from16 v1, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_2

    .line 3649
    invoke-static {p2, v1, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedSInt64List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto/16 :goto_3

    .line 3650
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_2
    if-nez v8, :cond_3

    .line 3651
    move v3, v1

    move-object v6, v5

    move/from16 v1, p5

    move-object v5, v4

    move/from16 v4, p4

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v5, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/ArrayDecoders;->decodeSInt64List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v1, v2

    move-object v4, v5

    move-object v5, v6

    move v2, v3

    .end local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v3, "position":I
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_3

    .line 3650
    .end local v3    # "position":I
    .restart local p3    # "position":I
    :cond_3
    move-object v12, v2

    move v2, v1

    move-object v1, v12

    goto/16 :goto_2

    .line 3640
    :pswitch_2
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_4

    .line 3641
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedSInt32List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .local v2, "position":I
    goto/16 :goto_3

    .line 3642
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_4
    if-nez v8, :cond_14

    .line 3643
    move v3, v2

    move-object v6, v5

    move-object v2, v1

    move-object v5, v4

    move/from16 v4, p4

    move/from16 v1, p5

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/ArrayDecoders;->decodeSInt32List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v1, v2

    move-object v4, v5

    move-object v5, v6

    move v2, v3

    .end local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .restart local v3    # "position":I
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_3

    .line 3623
    .end local v3    # "position":I
    .restart local p3    # "position":I
    :pswitch_3
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_5

    .line 3624
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v6, v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_1

    .line 3625
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_5
    if-nez v8, :cond_14

    .line 3626
    move v3, v2

    move-object v6, v5

    move-object v2, v1

    move-object v5, v4

    move/from16 v4, p4

    move/from16 v1, p5

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    move-object v4, v5

    move v6, v3

    .line 3630
    .end local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "position":I
    :goto_1
    nop

    .line 3634
    invoke-direct {p0, v9}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    iget-object v5, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    .line 3630
    move-object v2, v4

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v2, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    const/4 v4, 0x0

    move-object v0, p1

    move/from16 v1, p6

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/SchemaUtil;->filterUnknownEnumList(Ljava/lang/Object;ILjava/util/List;Lcom/google/protobuf/Internal$EnumVerifier;Ljava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;

    .line 3637
    move-object v4, v2

    .end local v2    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    move v2, v6

    goto/16 :goto_3

    .line 3617
    .end local v6    # "position":I
    .restart local p3    # "position":I
    :pswitch_4
    if-ne v8, v3, :cond_14

    .line 3618
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeBytesList(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .local v2, "position":I
    goto/16 :goto_3

    .line 3604
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :pswitch_5
    if-ne v8, v3, :cond_14

    .line 3605
    nop

    .line 3607
    invoke-direct {p0, v9}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v0

    .line 3606
    move-object v2, p2

    move/from16 v3, p3

    move/from16 v1, p5

    move-object/from16 v6, p14

    move-object v5, v4

    move/from16 v4, p4

    .end local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .restart local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-static/range {v0 .. v6}, Lcom/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/google/protobuf/Schema;I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    move-object v4, v5

    .end local v5    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local p3    # "position":I
    .local v0, "position":I
    .restart local v4    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    goto/16 :goto_3

    .line 3595
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :pswitch_6
    if-ne v8, v3, :cond_7

    .line 3596
    const-wide/32 v0, 0x20000000

    and-long v0, p9, v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_6

    .line 3597
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeStringList(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3599
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_6
    move-object v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v0, p5

    move-object/from16 v5, p14

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeStringListRequireUtf8(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3595
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_7
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    goto/16 :goto_2

    .line 3588
    :pswitch_7
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_8

    .line 3589
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedBoolList([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_3

    .line 3590
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_8
    if-nez v8, :cond_9

    .line 3591
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeBoolList(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v0, v1

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3590
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_9
    move-object v0, v1

    goto/16 :goto_2

    .line 3580
    :pswitch_8
    move-object v0, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_a

    .line 3581
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedFixed32List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto/16 :goto_3

    .line 3582
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_a
    if-ne v8, v1, :cond_b

    .line 3583
    move/from16 v3, p4

    move-object v1, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed32List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3582
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_b
    move-object v1, v0

    move v0, v2

    goto/16 :goto_2

    .line 3570
    :pswitch_9
    move-object v1, p2

    move/from16 v0, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_c

    .line 3571
    invoke-static {p2, v0, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedFixed64List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_3

    .line 3572
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_c
    if-ne v8, v2, :cond_d

    .line 3573
    move/from16 v3, p4

    move v2, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed64List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3572
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_d
    move v2, v0

    goto/16 :goto_2

    .line 3560
    :pswitch_a
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_e

    .line 3561
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedVarint32List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto/16 :goto_3

    .line 3562
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_e
    if-nez v8, :cond_14

    .line 3563
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto/16 :goto_3

    .line 3550
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :pswitch_b
    move-object v1, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_f

    .line 3551
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedVarint64List([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto :goto_3

    .line 3552
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_f
    if-nez v8, :cond_10

    .line 3553
    move/from16 v3, p4

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64List(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v0, v1

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_3

    .line 3552
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_10
    move-object v0, v1

    goto :goto_2

    .line 3540
    :pswitch_c
    move-object v0, p2

    move/from16 v2, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_11

    .line 3541
    invoke-static {p2, v2, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedFloatList([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    move v2, v1

    .end local p3    # "position":I
    .restart local v1    # "position":I
    goto :goto_3

    .line 3542
    .end local v1    # "position":I
    .restart local p3    # "position":I
    :cond_11
    if-ne v8, v1, :cond_12

    .line 3543
    move/from16 v3, p4

    move-object v1, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeFloatList(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_3

    .line 3542
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_12
    move-object v1, v0

    move v0, v2

    goto :goto_2

    .line 3532
    :pswitch_d
    move-object v1, p2

    move/from16 v0, p3

    move-object/from16 v5, p14

    if-ne v8, v3, :cond_13

    .line 3533
    invoke-static {p2, v0, v4, v5}, Lcom/google/protobuf/ArrayDecoders;->decodePackedDoubleList([BILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v0

    move v2, v0

    .end local p3    # "position":I
    .restart local v0    # "position":I
    goto :goto_3

    .line 3534
    .end local v0    # "position":I
    .restart local p3    # "position":I
    :cond_13
    if-ne v8, v2, :cond_14

    .line 3535
    move/from16 v3, p4

    move v2, v0

    move/from16 v0, p5

    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeDoubleList(I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .end local p3    # "position":I
    .restart local v2    # "position":I
    goto :goto_3

    .line 3670
    .end local v2    # "position":I
    .restart local p3    # "position":I
    :cond_14
    :goto_2
    move/from16 v2, p3

    .end local p3    # "position":I
    .restart local v2    # "position":I
    :goto_3
    return v2

    :pswitch_data_0
    .packed-switch 0x12
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_a
        :pswitch_3
        :pswitch_8
        :pswitch_9
        :pswitch_2
        :pswitch_1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_a
        :pswitch_3
        :pswitch_8
        :pswitch_9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private positionForFieldNumber(I)I
    .locals 1
    .param p1, "number"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "number"
        }
    .end annotation

    .line 4795
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget v0, p0, Lcom/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_0

    .line 4796
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v0

    return v0

    .line 4798
    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private positionForFieldNumber(II)I
    .locals 1
    .param p1, "number"    # I
    .param p2, "min"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "number",
            "min"
        }
    .end annotation

    .line 4802
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget v0, p0, Lcom/google/protobuf/MessageSchema;->minFieldNumber:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/google/protobuf/MessageSchema;->maxFieldNumber:I

    if-gt p1, v0, :cond_0

    .line 4803
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->slowPositionForFieldNumber(II)I

    move-result v0

    return v0

    .line 4805
    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private presenceMaskAndOffsetAt(I)I
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 4608
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v1, p1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method private readGroupList(Ljava/lang/Object;JLcom/google/protobuf/Reader;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "offset"    # J
    .param p4, "reader"    # Lcom/google/protobuf/Reader;
    .param p6, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "offset",
            "reader",
            "schema",
            "extensionRegistry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "J",
            "Lcom/google/protobuf/Reader;",
            "Lcom/google/protobuf/Schema<",
            "TE;>;",
            "Lcom/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4595
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p5, "schema":Lcom/google/protobuf/Schema;, "Lcom/google/protobuf/Schema<TE;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 4596
    invoke-interface {v0, p1, p2, p3}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 4595
    invoke-interface {p4, v0, p5, p6}, Lcom/google/protobuf/Reader;->readGroupList(Ljava/util/List;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 4597
    return-void
.end method

.method private readMessageList(Ljava/lang/Object;ILcom/google/protobuf/Reader;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Lcom/google/protobuf/Reader;
    .param p5, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "reader",
            "schema",
            "extensionRegistry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Lcom/google/protobuf/Reader;",
            "Lcom/google/protobuf/Schema<",
            "TE;>;",
            "Lcom/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4583
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p4, "schema":Lcom/google/protobuf/Schema;, "Lcom/google/protobuf/Schema<TE;>;"
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    .line 4584
    .local v0, "offset":J
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 4585
    invoke-interface {v2, p1, v0, v1}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 4584
    invoke-interface {p3, v2, p4, p5}, Lcom/google/protobuf/Reader;->readMessageList(Ljava/util/List;Lcom/google/protobuf/Schema;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 4586
    return-void
.end method

.method private readString(Ljava/lang/Object;ILcom/google/protobuf/Reader;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Lcom/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "reader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4553
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4555
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/google/protobuf/Reader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 4556
    :cond_0
    iget-boolean v0, p0, Lcom/google/protobuf/MessageSchema;->lite:Z

    if-eqz v0, :cond_1

    .line 4559
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/google/protobuf/Reader;->readString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 4563
    :cond_1
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v0

    invoke-interface {p3}, Lcom/google/protobuf/Reader;->readBytes()Lcom/google/protobuf/ByteString;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4565
    :goto_0
    return-void
.end method

.method private readStringList(Ljava/lang/Object;ILcom/google/protobuf/Reader;)V
    .locals 3
    .param p1, "message"    # Ljava/lang/Object;
    .param p2, "typeAndOffset"    # I
    .param p3, "reader"    # Lcom/google/protobuf/Reader;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "typeAndOffset",
            "reader"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4568
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4569
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    .line 4570
    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    .line 4569
    invoke-interface {p3, v0}, Lcom/google/protobuf/Reader;->readStringListRequireUtf8(Ljava/util/List;)V

    goto :goto_0

    .line 4572
    :cond_0
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    invoke-static {p2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Lcom/google/protobuf/ListFieldSchema;->mutableListAt(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v0

    invoke-interface {p3, v0}, Lcom/google/protobuf/Reader;->readStringList(Ljava/util/List;)V

    .line 4574
    :goto_0
    return-void
.end method

.method private static reflectField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6
    .param p1, "fieldName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "messageClass",
            "fieldName"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 602
    .local p0, "messageClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 603
    :catch_0
    move-exception v0

    .line 606
    .local v0, "e":Ljava/lang/NoSuchFieldException;
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 607
    .local v1, "fields":[Ljava/lang/reflect/Field;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 608
    .local v4, "field":Ljava/lang/reflect/Field;
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 609
    return-object v4

    .line 607
    .end local v4    # "field":Ljava/lang/reflect/Field;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 615
    :cond_1
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Field "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 619
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " not found. Known fields are "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 621
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private setFieldPresent(Ljava/lang/Object;I)V
    .locals 5
    .param p2, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I)V"
        }
    .end annotation

    .line 4767
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    .line 4768
    .local v0, "presenceMaskAndOffset":I
    const v1, 0xfffff

    and-int/2addr v1, v0

    int-to-long v1, v1

    .line 4769
    .local v1, "presenceFieldOffset":J
    const-wide/32 v3, 0xfffff

    cmp-long v3, v1, v3

    if-nez v3, :cond_0

    .line 4770
    return-void

    .line 4772
    :cond_0
    ushr-int/lit8 v3, v0, 0x14

    const/4 v4, 0x1

    shl-int v3, v4, v3

    .line 4773
    .local v3, "presenceMask":I
    nop

    .line 4776
    invoke-static {p1, v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v4

    or-int/2addr v4, v3

    .line 4773
    invoke-static {p1, v1, v2, v4}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 4777
    return-void
.end method

.method private setOneofPresent(Ljava/lang/Object;II)V
    .locals 2
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "fieldNumber",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II)V"
        }
    .end annotation

    .line 4791
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->presenceMaskAndOffsetAt(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {p1, v0, v1, p2}, Lcom/google/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 4792
    return-void
.end method

.method private slowPositionForFieldNumber(II)I
    .locals 4
    .param p1, "number"    # I
    .param p2, "min"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x0
        }
        names = {
            "number",
            "min"
        }
    .end annotation

    .line 4809
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, -0x1

    .line 4810
    .local v0, "max":I
    :goto_0
    if-gt p2, v0, :cond_2

    .line 4812
    add-int v1, v0, p2

    ushr-int/lit8 v1, v1, 0x1

    .line 4813
    .local v1, "mid":I
    mul-int/lit8 v2, v1, 0x3

    .line 4814
    .local v2, "pos":I
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v3

    .line 4815
    .local v3, "midFieldNumber":I
    if-ne p1, v3, :cond_0

    .line 4817
    return v2

    .line 4819
    :cond_0
    if-ge p1, v3, :cond_1

    .line 4821
    add-int/lit8 v0, v1, -0x1

    goto :goto_1

    .line 4824
    :cond_1
    add-int/lit8 p2, v1, 0x1

    .line 4826
    .end local v1    # "mid":I
    .end local v2    # "pos":I
    .end local v3    # "midFieldNumber":I
    :goto_1
    goto :goto_0

    .line 4827
    :cond_2
    const/4 v1, -0x1

    return v1
.end method

.method private static storeFieldData(Lcom/google/protobuf/FieldInfo;[II[Ljava/lang/Object;)V
    .locals 9
    .param p0, "fi"    # Lcom/google/protobuf/FieldInfo;
    .param p1, "buffer"    # [I
    .param p2, "bufferIndex"    # I
    .param p3, "objects"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "fi",
            "buffer",
            "bufferIndex",
            "objects"
        }
    .end annotation

    .line 743
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getOneof()Lcom/google/protobuf/OneofInfo;

    move-result-object v0

    .line 744
    .local v0, "oneof":Lcom/google/protobuf/OneofInfo;
    if-eqz v0, :cond_0

    .line 745
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getType()Lcom/google/protobuf/FieldType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->id()I

    move-result v1

    add-int/lit8 v1, v1, 0x33

    .line 746
    .local v1, "typeId":I
    invoke-virtual {v0}, Lcom/google/protobuf/OneofInfo;->getValueField()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-static {v2}, Lcom/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 747
    .local v2, "fieldOffset":I
    invoke-virtual {v0}, Lcom/google/protobuf/OneofInfo;->getCaseField()Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-static {v3}, Lcom/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    .line 748
    .local v3, "presenceFieldOffset":I
    const/4 v4, 0x0

    .local v4, "presenceMaskShift":I
    goto :goto_1

    .line 750
    .end local v1    # "typeId":I
    .end local v2    # "fieldOffset":I
    .end local v3    # "presenceFieldOffset":I
    .end local v4    # "presenceMaskShift":I
    :cond_0
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getType()Lcom/google/protobuf/FieldType;

    move-result-object v1

    .line 751
    .local v1, "type":Lcom/google/protobuf/FieldType;
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getField()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-static {v2}, Lcom/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v2, v2

    .line 752
    .restart local v2    # "fieldOffset":I
    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->id()I

    move-result v3

    .line 753
    .local v3, "typeId":I
    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->isList()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v1}, Lcom/google/protobuf/FieldType;->isMap()Z

    move-result v4

    if-nez v4, :cond_2

    .line 754
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getPresenceField()Ljava/lang/reflect/Field;

    move-result-object v4

    .line 755
    .local v4, "presenceField":Ljava/lang/reflect/Field;
    if-nez v4, :cond_1

    .line 756
    const v5, 0xfffff

    .local v5, "presenceFieldOffset":I
    goto :goto_0

    .line 758
    .end local v5    # "presenceFieldOffset":I
    :cond_1
    invoke-static {v4}, Lcom/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v5

    long-to-int v5, v5

    .line 760
    .restart local v5    # "presenceFieldOffset":I
    :goto_0
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getPresenceMask()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v4

    .line 761
    .local v4, "presenceMaskShift":I
    move v1, v3

    move v3, v5

    goto :goto_1

    .line 762
    .end local v4    # "presenceMaskShift":I
    .end local v5    # "presenceFieldOffset":I
    :cond_2
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getCachedSizeField()Ljava/lang/reflect/Field;

    move-result-object v4

    if-nez v4, :cond_3

    .line 763
    const/4 v4, 0x0

    .line 764
    .local v4, "presenceFieldOffset":I
    const/4 v5, 0x0

    move v1, v3

    move v3, v4

    move v4, v5

    .local v5, "presenceMaskShift":I
    goto :goto_1

    .line 766
    .end local v4    # "presenceFieldOffset":I
    .end local v5    # "presenceMaskShift":I
    :cond_3
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getCachedSizeField()Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-static {v4}, Lcom/google/protobuf/UnsafeUtil;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 767
    .restart local v4    # "presenceFieldOffset":I
    const/4 v5, 0x0

    move v1, v3

    move v3, v4

    move v4, v5

    .line 772
    .local v1, "typeId":I
    .local v3, "presenceFieldOffset":I
    .local v4, "presenceMaskShift":I
    :goto_1
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getFieldNumber()I

    move-result v5

    aput v5, p1, p2

    .line 773
    add-int/lit8 v5, p2, 0x1

    .line 774
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->isEnforceUtf8()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_4

    const/high16 v6, 0x20000000

    goto :goto_2

    :cond_4
    move v6, v7

    .line 775
    :goto_2
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->isRequired()Z

    move-result v8

    if-eqz v8, :cond_5

    const/high16 v7, 0x10000000

    :cond_5
    or-int/2addr v6, v7

    shl-int/lit8 v7, v1, 0x14

    or-int/2addr v6, v7

    or-int/2addr v6, v2

    aput v6, p1, v5

    .line 778
    add-int/lit8 v5, p2, 0x2

    shl-int/lit8 v6, v4, 0x14

    or-int/2addr v6, v3

    aput v6, p1, v5

    .line 780
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getMessageFieldClass()Ljava/lang/Class;

    move-result-object v5

    .line 781
    .local v5, "messageFieldClass":Ljava/lang/Object;
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getMapDefaultEntry()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7

    .line 782
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getMapDefaultEntry()Ljava/lang/Object;

    move-result-object v7

    aput-object v7, p3, v6

    .line 783
    if-eqz v5, :cond_6

    .line 784
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    aput-object v5, p3, v6

    goto :goto_3

    .line 785
    :cond_6
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getEnumVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 786
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getEnumVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v7

    aput-object v7, p3, v6

    goto :goto_3

    .line 789
    :cond_7
    if-eqz v5, :cond_8

    .line 790
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    aput-object v5, p3, v6

    goto :goto_3

    .line 791
    :cond_8
    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getEnumVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 792
    div-int/lit8 v6, p2, 0x3

    mul-int/lit8 v6, v6, 0x2

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p0}, Lcom/google/protobuf/FieldInfo;->getEnumVerifier()Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v7

    aput-object v7, p3, v6

    .line 795
    :cond_9
    :goto_3
    return-void
.end method

.method private storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 3
    .param p2, "pos"    # I
    .param p3, "field"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "pos",
            "field"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 4221
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    sget-object v0, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4222
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->setFieldPresent(Ljava/lang/Object;I)V

    .line 4223
    return-void
.end method

.method private storeOneofMessageField(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 3
    .param p2, "fieldNumber"    # I
    .param p3, "pos"    # I
    .param p4, "field"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "fieldNumber",
            "pos",
            "field"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;II",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 4248
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    sget-object v0, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v1

    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4249
    invoke-direct {p0, p1, p2, p3}, Lcom/google/protobuf/MessageSchema;->setOneofPresent(Ljava/lang/Object;II)V

    .line 4250
    return-void
.end method

.method private throwIllegalArgumentException()Z
    .locals 1
    .annotation runtime Lcom/google/protobuf/DoNotInline;
    .end annotation

    .line 4836
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static type(I)I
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

    .line 4612
    const/high16 v0, 0xff00000

    and-int/2addr v0, p0

    ushr-int/lit8 v0, v0, 0x14

    return v0
.end method

.method private typeAndOffsetAt(I)I
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pos"
        }
    .end annotation

    .line 4604
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v1, p1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .locals 21
    .param p2, "writer"    # Lcom/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "writer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2032
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    const/4 v2, 0x0

    .line 2033
    .local v2, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    const/4 v3, 0x0

    .line 2034
    .local v3, "nextExtension":Ljava/util/Map$Entry;
    iget-boolean v4, v0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v4, :cond_0

    .line 2035
    iget-object v4, v0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v4, v1}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v4

    .line 2036
    .local v4, "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    invoke-virtual {v4}, Lcom/google/protobuf/FieldSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 2037
    invoke-virtual {v4}, Lcom/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2038
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v3, v5

    check-cast v3, Ljava/util/Map$Entry;

    move-object v7, v2

    goto :goto_0

    .line 2042
    .end local v4    # "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    :cond_0
    move-object v7, v2

    .end local v2    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .local v7, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    :goto_0
    const v2, 0xfffff

    .line 2043
    .local v2, "currentPresenceFieldOffset":I
    const/4 v4, 0x0

    .line 2044
    .local v4, "currentPresenceField":I
    iget-object v5, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v8, v5

    .line 2045
    .local v8, "bufferLength":I
    sget-object v9, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 2046
    .local v9, "unsafe":Lsun/misc/Unsafe;
    const/4 v5, 0x0

    .local v5, "pos":I
    :goto_1
    if-ge v5, v8, :cond_1a

    .line 2047
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v11

    .line 2048
    .local v11, "typeAndOffset":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v12

    .line 2049
    .local v12, "number":I
    invoke-static {v11}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v13

    .line 2051
    .local v13, "fieldType":I
    const/4 v14, 0x0

    .line 2052
    .local v14, "presenceMask":I
    const/16 v15, 0x11

    if-gt v13, v15, :cond_3

    .line 2053
    iget-object v15, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v16, v5, 0x2

    aget v15, v15, v16

    .line 2054
    .local v15, "presenceMaskAndOffset":I
    const/16 v16, 0x1

    const v17, 0xfffff

    and-int v10, v15, v17

    .line 2060
    .local v10, "presenceFieldOffset":I
    if-eq v10, v2, :cond_2

    .line 2061
    move v2, v10

    .line 2063
    move-object/from16 v18, v3

    move/from16 v3, v17

    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .local v18, "nextExtension":Ljava/util/Map$Entry;
    if-ne v2, v3, :cond_1

    .line 2064
    move/from16 v17, v2

    const/4 v2, 0x0

    goto :goto_2

    .line 2065
    :cond_1
    move/from16 v17, v2

    .end local v2    # "currentPresenceFieldOffset":I
    .local v17, "currentPresenceFieldOffset":I
    int-to-long v2, v10

    invoke-virtual {v9, v1, v2, v3}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v2

    :goto_2
    move v4, v2

    move/from16 v2, v17

    goto :goto_3

    .line 2060
    .end local v17    # "currentPresenceFieldOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v2    # "currentPresenceFieldOffset":I
    .restart local v3    # "nextExtension":Ljava/util/Map$Entry;
    :cond_2
    move-object/from16 v18, v3

    .line 2068
    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v18    # "nextExtension":Ljava/util/Map$Entry;
    :goto_3
    ushr-int/lit8 v3, v15, 0x14

    shl-int v14, v16, v3

    move v3, v2

    move-object/from16 v10, v18

    goto :goto_4

    .line 2052
    .end local v10    # "presenceFieldOffset":I
    .end local v15    # "presenceMaskAndOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v3    # "nextExtension":Ljava/util/Map$Entry;
    :cond_3
    move-object/from16 v18, v3

    const/16 v16, 0x1

    .end local v3    # "nextExtension":Ljava/util/Map$Entry;
    .restart local v18    # "nextExtension":Ljava/util/Map$Entry;
    move v3, v2

    move-object/from16 v10, v18

    .line 2072
    .end local v2    # "currentPresenceFieldOffset":I
    .end local v18    # "nextExtension":Ljava/util/Map$Entry;
    .local v3, "currentPresenceFieldOffset":I
    .local v10, "nextExtension":Ljava/util/Map$Entry;
    :goto_4
    if-eqz v10, :cond_5

    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v10}, Lcom/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v2

    if-gt v2, v12, :cond_5

    .line 2073
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v6, v10}, Lcom/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2074
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_5

    :cond_4
    const/4 v2, 0x0

    :goto_5
    move-object v10, v2

    goto :goto_4

    .line 2076
    :cond_5
    move-object v15, v7

    move/from16 v17, v8

    .end local v7    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v8    # "bufferLength":I
    .local v15, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .local v17, "bufferLength":I
    invoke-static {v11}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    .line 2078
    .local v7, "offset":J
    packed-switch v13, :pswitch_data_0

    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .local v18, "currentPresenceFieldOffset":I
    goto/16 :goto_6

    .line 2416
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_0
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 2417
    nop

    .line 2418
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 2417
    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    goto/16 :goto_6

    .line 2416
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_6
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    goto/16 :goto_6

    .line 2411
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_1
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2412
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_6

    .line 2406
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_2
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2407
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_6

    .line 2401
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_3
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2402
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_6

    .line 2396
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_4
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2397
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_6

    .line 2391
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_5
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2392
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_6

    .line 2386
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_6
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2387
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_6

    .line 2381
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_7
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2382
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/protobuf/ByteString;

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_6

    .line 2375
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_8
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2376
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 2377
    .local v2, "value":Ljava/lang/Object;
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    .line 2378
    .end local v2    # "value":Ljava/lang/Object;
    goto/16 :goto_6

    .line 2370
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_9
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2371
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v12, v2, v6}, Lcom/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_6

    .line 2365
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_a
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2366
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_6

    .line 2360
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_b
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2361
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_6

    .line 2355
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_c
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2356
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_6

    .line 2350
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_d
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2351
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_6

    .line 2345
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_e
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2346
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_6

    .line 2340
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_f
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2341
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_6

    .line 2335
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_10
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2336
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v2

    invoke-interface {v6, v12, v2}, Lcom/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_6

    .line 2330
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_11
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v1, v12, v5}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 2331
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_6

    .line 2327
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_12
    move/from16 v18, v3

    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v6, v12, v2, v5}, Lcom/google/protobuf/MessageSchema;->writeMapHelper(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V

    .line 2328
    goto/16 :goto_6

    .line 2319
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :pswitch_13
    move/from16 v18, v3

    .line 2320
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 2321
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2323
    move/from16 v19, v4

    .end local v4    # "currentPresenceField":I
    .local v19, "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v4

    .line 2319
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/Schema;)V

    .line 2324
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2315
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_14
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2316
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2315
    move/from16 v4, v16

    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2317
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2311
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_15
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2312
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2311
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2313
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2307
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_16
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2308
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2307
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2309
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2303
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_17
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2304
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2303
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2305
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2299
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_18
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2300
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2299
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2301
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2295
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_19
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2296
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2295
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2297
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2291
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1a
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2292
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2291
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2293
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2286
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1b
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2287
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2286
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2289
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2282
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1c
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2283
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2282
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2284
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2278
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1d
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2279
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2278
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2280
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2274
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1e
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2275
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2274
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2276
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2270
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_1f
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2271
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2270
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2272
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2266
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_20
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2267
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2266
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2268
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2262
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_21
    move/from16 v18, v3

    move/from16 v19, v4

    move/from16 v4, v16

    .line 2263
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2262
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2264
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2257
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_22
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2258
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2257
    const/4 v4, 0x0

    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2259
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2253
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_23
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2254
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2253
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2255
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2249
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_24
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2250
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2249
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2251
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2245
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_25
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2246
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2245
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2247
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2241
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_26
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2242
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2241
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2243
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2237
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_27
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2238
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2237
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2239
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2233
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_28
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2234
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2233
    invoke-static {v2, v3, v6}, Lcom/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    .line 2235
    goto/16 :goto_6

    .line 2226
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_29
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2227
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    .line 2228
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2230
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v4

    .line 2226
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/Schema;)V

    .line 2231
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2222
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2a
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2223
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2222
    invoke-static {v2, v3, v6}, Lcom/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    .line 2224
    goto/16 :goto_6

    .line 2218
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2b
    move/from16 v18, v3

    move/from16 v19, v4

    .line 2219
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2218
    const/4 v4, 0x0

    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2220
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2214
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2c
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2215
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2214
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2216
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2210
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2d
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2211
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2210
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2212
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2206
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2e
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2207
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2206
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2208
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2202
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_2f
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2203
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2202
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2204
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2198
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_30
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2199
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2198
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2200
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2194
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_31
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2195
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2194
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2196
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2190
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_32
    move/from16 v18, v3

    move/from16 v19, v4

    const/4 v4, 0x0

    .line 2191
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    invoke-direct {v0, v5}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v2

    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2190
    invoke-static {v2, v3, v6, v4}, Lcom/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2192
    move/from16 v4, v19

    goto/16 :goto_6

    .line 2183
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    :pswitch_33
    move/from16 v18, v3

    move/from16 v19, v4

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .restart local v18    # "currentPresenceFieldOffset":I
    .restart local v19    # "currentPresenceField":I
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .end local v18    # "currentPresenceFieldOffset":I
    .end local v19    # "currentPresenceField":I
    .local v2, "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .restart local v4    # "currentPresenceField":I
    .local v5, "presenceMask":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 2185
    nop

    .line 2186
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v1

    .line 2185
    invoke-interface {v6, v12, v14, v1}, Lcom/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2183
    :cond_7
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2177
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_34
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_8

    .line 2179
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .local v0, "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeSInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2177
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_8
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2171
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_35
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_9

    .line 2173
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeSInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2171
    :cond_9
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2165
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_36
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_a

    .line 2167
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeSFixed64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2165
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_a
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2159
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_37
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_b

    .line 2161
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeSFixed32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2159
    :cond_b
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2153
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_38
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 2155
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeEnum(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2153
    :cond_c
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2147
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_39
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_d

    .line 2149
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeUInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2147
    :cond_d
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2141
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_3a
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_e

    .line 2143
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/ByteString;

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2141
    :cond_e
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2134
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_3b
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_f

    .line 2136
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    .line 2137
    .local v14, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v1

    invoke-interface {v6, v12, v14, v1}, Lcom/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    .line 2138
    .end local v14    # "value":Ljava/lang/Object;
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2134
    :cond_f
    move-object/from16 v1, p1

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2128
    .end local v2    # "pos":I
    .local v5, "pos":I
    .local v14, "presenceMask":I
    :pswitch_3c
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_10

    .line 2130
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v12, v14, v6}, Lcom/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2128
    :cond_10
    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2122
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_3d
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_11

    .line 2124
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeBool(IZ)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2122
    :cond_11
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2116
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_3e
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_12

    .line 2118
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeFixed32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2116
    :cond_12
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2110
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_3f
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_13

    .line 2112
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeFixed64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2110
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_13
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2104
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_40
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_14

    .line 2106
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeInt32(II)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2104
    :cond_14
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto/16 :goto_6

    .line 2098
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_41
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_15

    .line 2100
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeUInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2098
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_15
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_6

    .line 2092
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_42
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_16

    .line 2094
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-virtual {v9, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeInt64(IJ)V

    move v5, v0

    move-object/from16 v0, p0

    goto :goto_6

    .line 2092
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_16
    move v0, v2

    move/from16 v18, v3

    .end local v2    # "pos":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v0    # "pos":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v5, v0

    move-object/from16 v0, p0

    goto :goto_6

    .line 2086
    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v3    # "currentPresenceFieldOffset":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_43
    move/from16 v18, v3

    move v0, v5

    move v5, v14

    .end local v3    # "currentPresenceFieldOffset":I
    .end local v14    # "presenceMask":I
    .restart local v0    # "pos":I
    .local v5, "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    move v2, v0

    move-object/from16 v0, p0

    .end local v0    # "pos":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "pos":I
    .restart local v3    # "currentPresenceFieldOffset":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    if-eqz v14, :cond_17

    .line 2088
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v0

    invoke-interface {v6, v12, v0}, Lcom/google/protobuf/Writer;->writeFloat(IF)V

    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto :goto_6

    .line 2086
    :cond_17
    move-object/from16 v0, p0

    move v5, v2

    move/from16 v18, v3

    goto :goto_6

    .line 2080
    .end local v2    # "pos":I
    .local v5, "pos":I
    .restart local v14    # "presenceMask":I
    :pswitch_44
    move v2, v5

    move v5, v14

    .end local v14    # "presenceMask":I
    .restart local v2    # "pos":I
    .local v5, "presenceMask":I
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v14

    move/from16 v20, v5

    move v5, v2

    move/from16 v2, v20

    .local v2, "presenceMask":I
    .local v5, "pos":I
    if-eqz v14, :cond_18

    .line 2082
    move v14, v2

    move/from16 v18, v3

    .end local v2    # "presenceMask":I
    .end local v3    # "currentPresenceFieldOffset":I
    .restart local v14    # "presenceMask":I
    .restart local v18    # "currentPresenceFieldOffset":I
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-interface {v6, v12, v2, v3}, Lcom/google/protobuf/Writer;->writeDouble(ID)V

    goto :goto_6

    .line 2080
    .end local v14    # "presenceMask":I
    .end local v18    # "currentPresenceFieldOffset":I
    .restart local v2    # "presenceMask":I
    .restart local v3    # "currentPresenceFieldOffset":I
    :cond_18
    move v14, v2

    move/from16 v18, v3

    .line 2046
    .end local v2    # "presenceMask":I
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v7    # "offset":J
    .end local v11    # "typeAndOffset":I
    .end local v12    # "number":I
    .end local v13    # "fieldType":I
    .restart local v18    # "currentPresenceFieldOffset":I
    :cond_19
    :goto_6
    add-int/lit8 v5, v5, 0x3

    move-object v3, v10

    move-object v7, v15

    move/from16 v8, v17

    move/from16 v2, v18

    goto/16 :goto_1

    .end local v10    # "nextExtension":Ljava/util/Map$Entry;
    .end local v15    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v17    # "bufferLength":I
    .end local v18    # "currentPresenceFieldOffset":I
    .local v2, "currentPresenceFieldOffset":I
    .local v3, "nextExtension":Ljava/util/Map$Entry;
    .local v7, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .restart local v8    # "bufferLength":I
    :cond_1a
    move-object/from16 v18, v3

    move-object v15, v7

    move/from16 v17, v8

    .line 2426
    .end local v5    # "pos":I
    .end local v7    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .end local v8    # "bufferLength":I
    .restart local v15    # "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    .restart local v17    # "bufferLength":I
    :goto_7
    if-eqz v3, :cond_1c

    .line 2427
    iget-object v5, v0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v5, v6, v3}, Lcom/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2428
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    goto :goto_8

    :cond_1b
    const/4 v5, 0x0

    :goto_8
    move-object v3, v5

    goto :goto_7

    .line 2430
    :cond_1c
    iget-object v5, v0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v5, v1, v6}, Lcom/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    .line 2431
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .locals 10
    .param p2, "writer"    # Lcom/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "writer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2434
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Lcom/google/protobuf/MessageSchema;->writeUnknownInMessageTo(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    .line 2436
    const/4 v0, 0x0

    .line 2437
    .local v0, "extensionIterator":Ljava/util/Iterator;, "Ljava/util/Iterator<+Ljava/util/Map$Entry<**>;>;"
    const/4 v1, 0x0

    .line 2438
    .local v1, "nextExtension":Ljava/util/Map$Entry;
    iget-boolean v2, p0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_0

    .line 2439
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, p1}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v2

    .line 2440
    .local v2, "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    invoke-virtual {v2}, Lcom/google/protobuf/FieldSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2441
    invoke-virtual {v2}, Lcom/google/protobuf/FieldSet;->descendingIterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2442
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v1, v3

    check-cast v1, Ljava/util/Map$Entry;

    .line 2446
    .end local v2    # "extensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    :cond_0
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x3

    .local v2, "pos":I
    :goto_0
    const/4 v3, 0x0

    if-ltz v2, :cond_4

    .line 2447
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v4

    .line 2448
    .local v4, "typeAndOffset":I
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    .line 2451
    .local v5, "number":I
    :goto_1
    if-eqz v1, :cond_2

    iget-object v6, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, v1}, Lcom/google/protobuf/ExtensionSchema;->extensionNumber(Ljava/util/Map$Entry;)I

    move-result v6

    if-le v6, v5, :cond_2

    .line 2452
    iget-object v6, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v6, p2, v1}, Lcom/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2453
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    goto :goto_2

    :cond_1
    move-object v6, v3

    :goto_2
    move-object v1, v6

    goto :goto_1

    .line 2456
    :cond_2
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_3

    .line 2865
    :pswitch_0
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2866
    nop

    .line 2868
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2869
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    .line 2866
    invoke-interface {p2, v5, v3, v6}, Lcom/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    goto/16 :goto_3

    .line 2860
    :pswitch_1
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2861
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_3

    .line 2855
    :pswitch_2
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2856
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_3

    .line 2850
    :pswitch_3
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2851
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_3

    .line 2845
    :pswitch_4
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2846
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_3

    .line 2840
    :pswitch_5
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2841
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_3

    .line 2835
    :pswitch_6
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2836
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_3

    .line 2829
    :pswitch_7
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2830
    nop

    .line 2831
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    .line 2830
    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_3

    .line 2823
    :pswitch_8
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2824
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2825
    .local v3, "value":Ljava/lang/Object;
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v3, v6}, Lcom/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    .line 2826
    .end local v3    # "value":Ljava/lang/Object;
    goto/16 :goto_3

    .line 2818
    :pswitch_9
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2819
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v5, v3, p2}, Lcom/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_3

    .line 2813
    :pswitch_a
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2814
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofBooleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_3

    .line 2808
    :pswitch_b
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2809
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeFixed32(II)V

    goto/16 :goto_3

    .line 2803
    :pswitch_c
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2804
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeFixed64(IJ)V

    goto/16 :goto_3

    .line 2798
    :pswitch_d
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2799
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeInt32(II)V

    goto/16 :goto_3

    .line 2793
    :pswitch_e
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2794
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeUInt64(IJ)V

    goto/16 :goto_3

    .line 2788
    :pswitch_f
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2789
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeInt64(IJ)V

    goto/16 :goto_3

    .line 2783
    :pswitch_10
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2784
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofFloatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeFloat(IF)V

    goto/16 :goto_3

    .line 2778
    :pswitch_11
    invoke-direct {p0, p1, v5, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2779
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->oneofDoubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeDouble(ID)V

    goto/16 :goto_3

    .line 2775
    :pswitch_12
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, p2, v5, v3, v2}, Lcom/google/protobuf/MessageSchema;->writeMapHelper(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V

    .line 2776
    goto/16 :goto_3

    .line 2767
    :pswitch_13
    nop

    .line 2769
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2771
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    .line 2767
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeGroupList(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/Schema;)V

    .line 2772
    goto/16 :goto_3

    .line 2760
    :pswitch_14
    nop

    .line 2762
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2760
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2765
    goto/16 :goto_3

    .line 2753
    :pswitch_15
    nop

    .line 2755
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2753
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2758
    goto/16 :goto_3

    .line 2746
    :pswitch_16
    nop

    .line 2748
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2746
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2751
    goto/16 :goto_3

    .line 2739
    :pswitch_17
    nop

    .line 2741
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2739
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2744
    goto/16 :goto_3

    .line 2732
    :pswitch_18
    nop

    .line 2734
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2732
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2737
    goto/16 :goto_3

    .line 2725
    :pswitch_19
    nop

    .line 2727
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2725
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2730
    goto/16 :goto_3

    .line 2718
    :pswitch_1a
    nop

    .line 2720
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2718
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2723
    goto/16 :goto_3

    .line 2710
    :pswitch_1b
    nop

    .line 2712
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2710
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2716
    goto/16 :goto_3

    .line 2703
    :pswitch_1c
    nop

    .line 2705
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2703
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2708
    goto/16 :goto_3

    .line 2696
    :pswitch_1d
    nop

    .line 2698
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2696
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2701
    goto/16 :goto_3

    .line 2689
    :pswitch_1e
    nop

    .line 2691
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2689
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2694
    goto/16 :goto_3

    .line 2682
    :pswitch_1f
    nop

    .line 2684
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2682
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2687
    goto/16 :goto_3

    .line 2675
    :pswitch_20
    nop

    .line 2677
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2675
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2680
    goto/16 :goto_3

    .line 2668
    :pswitch_21
    nop

    .line 2670
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    invoke-static {p1, v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2668
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2673
    goto/16 :goto_3

    .line 2661
    :pswitch_22
    nop

    .line 2663
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2661
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeSInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2666
    goto/16 :goto_3

    .line 2654
    :pswitch_23
    nop

    .line 2656
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2654
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeSInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2659
    goto/16 :goto_3

    .line 2647
    :pswitch_24
    nop

    .line 2649
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2647
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeSFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2652
    goto/16 :goto_3

    .line 2640
    :pswitch_25
    nop

    .line 2642
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2640
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeSFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2645
    goto/16 :goto_3

    .line 2633
    :pswitch_26
    nop

    .line 2635
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2633
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeEnumList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2638
    goto/16 :goto_3

    .line 2626
    :pswitch_27
    nop

    .line 2628
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2626
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeUInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2631
    goto/16 :goto_3

    .line 2620
    :pswitch_28
    nop

    .line 2622
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2620
    invoke-static {v5, v3, p2}, Lcom/google/protobuf/SchemaUtil;->writeBytesList(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    .line 2624
    goto/16 :goto_3

    .line 2613
    :pswitch_29
    nop

    .line 2615
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2617
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    .line 2613
    invoke-static {v5, v3, p2, v6}, Lcom/google/protobuf/SchemaUtil;->writeMessageList(ILjava/util/List;Lcom/google/protobuf/Writer;Lcom/google/protobuf/Schema;)V

    .line 2618
    goto/16 :goto_3

    .line 2609
    :pswitch_2a
    nop

    .line 2610
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2609
    invoke-static {v5, v3, p2}, Lcom/google/protobuf/SchemaUtil;->writeStringList(ILjava/util/List;Lcom/google/protobuf/Writer;)V

    .line 2611
    goto/16 :goto_3

    .line 2602
    :pswitch_2b
    nop

    .line 2604
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2602
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeBoolList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2607
    goto/16 :goto_3

    .line 2595
    :pswitch_2c
    nop

    .line 2597
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2595
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeFixed32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2600
    goto/16 :goto_3

    .line 2588
    :pswitch_2d
    nop

    .line 2590
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2588
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeFixed64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2593
    goto/16 :goto_3

    .line 2581
    :pswitch_2e
    nop

    .line 2583
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2581
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeInt32List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2586
    goto/16 :goto_3

    .line 2574
    :pswitch_2f
    nop

    .line 2576
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2574
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeUInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2579
    goto/16 :goto_3

    .line 2567
    :pswitch_30
    nop

    .line 2569
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2567
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeInt64List(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2572
    goto/16 :goto_3

    .line 2560
    :pswitch_31
    nop

    .line 2562
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2560
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeFloatList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2565
    goto/16 :goto_3

    .line 2553
    :pswitch_32
    nop

    .line 2555
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v8

    invoke-static {p1, v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2553
    invoke-static {v5, v3, p2, v7}, Lcom/google/protobuf/SchemaUtil;->writeDoubleList(ILjava/util/List;Lcom/google/protobuf/Writer;Z)V

    .line 2558
    goto/16 :goto_3

    .line 2545
    :pswitch_33
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2546
    nop

    .line 2548
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2549
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    .line 2546
    invoke-interface {p2, v5, v3, v6}, Lcom/google/protobuf/Writer;->writeGroup(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    goto/16 :goto_3

    .line 2540
    :pswitch_34
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2541
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeSInt64(IJ)V

    goto/16 :goto_3

    .line 2535
    :pswitch_35
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2536
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeSInt32(II)V

    goto/16 :goto_3

    .line 2530
    :pswitch_36
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2531
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeSFixed64(IJ)V

    goto/16 :goto_3

    .line 2525
    :pswitch_37
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2526
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeSFixed32(II)V

    goto/16 :goto_3

    .line 2520
    :pswitch_38
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2521
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeEnum(II)V

    goto/16 :goto_3

    .line 2515
    :pswitch_39
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2516
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeUInt32(II)V

    goto/16 :goto_3

    .line 2509
    :pswitch_3a
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2510
    nop

    .line 2511
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    .line 2510
    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    goto/16 :goto_3

    .line 2503
    :pswitch_3b
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2504
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    .line 2505
    .restart local v3    # "value":Ljava/lang/Object;
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v6

    invoke-interface {p2, v5, v3, v6}, Lcom/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)V

    .line 2506
    .end local v3    # "value":Ljava/lang/Object;
    goto/16 :goto_3

    .line 2498
    :pswitch_3c
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2499
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-direct {p0, v5, v3, p2}, Lcom/google/protobuf/MessageSchema;->writeString(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto/16 :goto_3

    .line 2493
    :pswitch_3d
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2494
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->booleanAt(Ljava/lang/Object;J)Z

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeBool(IZ)V

    goto/16 :goto_3

    .line 2488
    :pswitch_3e
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2489
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeFixed32(II)V

    goto :goto_3

    .line 2483
    :pswitch_3f
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2484
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeFixed64(IJ)V

    goto :goto_3

    .line 2478
    :pswitch_40
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2479
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->intAt(Ljava/lang/Object;J)I

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeInt32(II)V

    goto :goto_3

    .line 2473
    :pswitch_41
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2474
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeUInt64(IJ)V

    goto :goto_3

    .line 2468
    :pswitch_42
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2469
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->longAt(Ljava/lang/Object;J)J

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeInt64(IJ)V

    goto :goto_3

    .line 2463
    :pswitch_43
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2464
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->floatAt(Ljava/lang/Object;J)F

    move-result v3

    invoke-interface {p2, v5, v3}, Lcom/google/protobuf/Writer;->writeFloat(IF)V

    goto :goto_3

    .line 2458
    :pswitch_44
    invoke-direct {p0, p1, v2}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2459
    invoke-static {v4}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    invoke-static {p1, v6, v7}, Lcom/google/protobuf/MessageSchema;->doubleAt(Ljava/lang/Object;J)D

    move-result-wide v6

    invoke-interface {p2, v5, v6, v7}, Lcom/google/protobuf/Writer;->writeDouble(ID)V

    .line 2446
    .end local v4    # "typeAndOffset":I
    .end local v5    # "number":I
    :cond_3
    :goto_3
    add-int/lit8 v2, v2, -0x3

    goto/16 :goto_0

    .line 2876
    .end local v2    # "pos":I
    :cond_4
    :goto_4
    if-eqz v1, :cond_6

    .line 2877
    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, p2, v1}, Lcom/google/protobuf/ExtensionSchema;->serializeExtension(Lcom/google/protobuf/Writer;Ljava/util/Map$Entry;)V

    .line 2878
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    goto :goto_5

    :cond_5
    move-object v2, v3

    :goto_5
    move-object v1, v2

    goto :goto_4

    .line 2880
    :cond_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeMapHelper(Lcom/google/protobuf/Writer;ILjava/lang/Object;I)V
    .locals 2
    .param p1, "writer"    # Lcom/google/protobuf/Writer;
    .param p2, "number"    # I
    .param p3, "mapField"    # Ljava/lang/Object;
    .param p4, "pos"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "writer",
            "number",
            "mapField",
            "pos"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/Writer;",
            "I",
            "Ljava/lang/Object;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2884
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    if-eqz p3, :cond_0

    .line 2885
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 2887
    invoke-direct {p0, p4}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/google/protobuf/MapFieldSchema;->forMapMetadata(Ljava/lang/Object;)Lcom/google/protobuf/MapEntryLite$Metadata;

    move-result-object v0

    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 2888
    invoke-interface {v1, p3}, Lcom/google/protobuf/MapFieldSchema;->forMapData(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 2885
    invoke-interface {p1, p2, v0, v1}, Lcom/google/protobuf/Writer;->writeMap(ILcom/google/protobuf/MapEntryLite$Metadata;Ljava/util/Map;)V

    .line 2890
    :cond_0
    return-void
.end method

.method private writeString(ILjava/lang/Object;Lcom/google/protobuf/Writer;)V
    .locals 1
    .param p1, "fieldNumber"    # I
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "writer"    # Lcom/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "fieldNumber",
            "value",
            "writer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4545
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 4546
    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    invoke-interface {p3, p1, v0}, Lcom/google/protobuf/Writer;->writeString(ILjava/lang/String;)V

    goto :goto_0

    .line 4548
    :cond_0
    move-object v0, p2

    check-cast v0, Lcom/google/protobuf/ByteString;

    invoke-interface {p3, p1, v0}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    .line 4550
    :goto_0
    return-void
.end method

.method private writeUnknownInMessageTo(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .locals 1
    .param p3, "writer"    # Lcom/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "schema",
            "message",
            "writer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<UT:",
            "Ljava/lang/Object;",
            "UB:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/protobuf/UnknownFieldSchema<",
            "TUT;TUB;>;TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2894
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "schema":Lcom/google/protobuf/UnknownFieldSchema;, "Lcom/google/protobuf/UnknownFieldSchema<TUT;TUB;>;"
    .local p2, "message":Ljava/lang/Object;, "TT;"
    invoke-virtual {p1, p2}, Lcom/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0, p3}, Lcom/google/protobuf/UnknownFieldSchema;->writeTo(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    .line 2895
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "other"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation

    .line 804
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    .line 805
    .local v0, "bufferLength":I
    const/4 v1, 0x0

    move v5, v1

    .local v5, "pos":I
    :goto_0
    const/4 v1, 0x0

    if-ge v5, v0, :cond_2

    .line 806
    invoke-direct {p0, v5}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v9

    .line 807
    .local v9, "typeAndOffset":I
    invoke-static {v9}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v6

    .line 811
    .local v6, "type":I
    const/16 v2, 0x32

    if-le v6, v2, :cond_0

    const/16 v2, 0x45

    if-ge v6, v2, :cond_0

    .line 812
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    goto :goto_1

    .line 814
    :cond_0
    invoke-static {v9}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "other":Ljava/lang/Object;, "TT;"
    .local v3, "message":Ljava/lang/Object;, "TT;"
    .local v4, "other":Ljava/lang/Object;, "TT;"
    invoke-direct/range {v2 .. v8}, Lcom/google/protobuf/MessageSchema;->equalsAtPosition(Ljava/lang/Object;Ljava/lang/Object;IIJ)Z

    move-result p1

    if-nez p1, :cond_1

    .line 815
    return v1

    .line 805
    .end local v6    # "type":I
    .end local v9    # "typeAndOffset":I
    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x3

    move-object p1, v3

    move-object p2, v4

    goto :goto_0

    .end local v3    # "message":Ljava/lang/Object;, "TT;"
    .end local v4    # "other":Ljava/lang/Object;, "TT;"
    .restart local p1    # "message":Ljava/lang/Object;, "TT;"
    .restart local p2    # "other":Ljava/lang/Object;, "TT;"
    :cond_2
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .line 820
    .end local v5    # "pos":I
    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "other":Ljava/lang/Object;, "TT;"
    .restart local v3    # "message":Ljava/lang/Object;, "TT;"
    .restart local v4    # "other":Ljava/lang/Object;, "TT;"
    iget p1, v2, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    .local p1, "i":I
    :goto_2
    iget-object p2, v2, Lcom/google/protobuf/MessageSchema;->intArray:[I

    array-length p2, p2

    if-ge p1, p2, :cond_6

    .line 821
    iget-object p2, v2, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget p2, p2, p1

    .line 822
    .local p2, "pos":I
    invoke-direct {p0, v3, v4, p2}, Lcom/google/protobuf/MessageSchema;->isOneofCaseEqual(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v5

    if-nez v5, :cond_3

    .line 823
    return v1

    .line 828
    :cond_3
    invoke-direct {p0, v3, v1, p2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 829
    goto :goto_3

    .line 834
    :cond_4
    invoke-direct {p0, p2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5

    .line 835
    .local v5, "typeAndOffset":I
    invoke-static {v5}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v6

    .line 836
    .local v6, "offset":J
    nop

    .line 837
    invoke-static {v3, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v4, v6, v7}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v9

    .line 836
    invoke-static {v8, v9}, Lcom/google/protobuf/SchemaUtil;->safeEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 838
    return v1

    .line 820
    .end local v5    # "typeAndOffset":I
    .end local v6    # "offset":J
    .end local p2    # "pos":I
    :cond_5
    :goto_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 842
    .end local p1    # "i":I
    :cond_6
    iget-object p1, v2, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-virtual {p1, v3}, Lcom/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 843
    .local p1, "messageUnknown":Ljava/lang/Object;
    iget-object p2, v2, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-virtual {p2, v4}, Lcom/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 844
    .local p2, "otherUnknown":Ljava/lang/Object;
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 845
    return v1

    .line 848
    :cond_7
    iget-boolean v1, v2, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_8

    .line 849
    iget-object v1, v2, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v1, v3}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v1

    .line 850
    .local v1, "messageExtensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    iget-object v5, v2, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v5, v4}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v5

    .line 851
    .local v5, "otherExtensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    invoke-virtual {v1, v5}, Lcom/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result v6

    return v6

    .line 853
    .end local v1    # "messageExtensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    .end local v5    # "otherExtensions":Lcom/google/protobuf/FieldSet;, "Lcom/google/protobuf/FieldSet<*>;"
    :cond_8
    const/4 v1, 0x1

    return v1
.end method

.method getSchemaSize()I
    .locals 1

    .line 4831
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public getSerializedSize(Ljava/lang/Object;)I
    .locals 20
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 1420
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1422
    .local v2, "size":I
    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 1423
    .local v6, "unsafe":Lsun/misc/Unsafe;
    const v3, 0xfffff

    .line 1424
    .local v3, "currentPresenceFieldOffset":I
    const/4 v4, 0x0

    .line 1425
    .local v4, "currentPresenceField":I
    const/4 v5, 0x0

    move v7, v2

    move v2, v5

    .local v2, "i":I
    .local v7, "size":I
    :goto_0
    iget-object v5, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v5, v5

    if-ge v2, v5, :cond_24

    .line 1426
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v8

    .line 1427
    .local v8, "typeAndOffset":I
    invoke-static {v8}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v9

    .line 1428
    .local v9, "fieldType":I
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v10

    .line 1430
    .local v10, "number":I
    const/4 v5, 0x0

    .line 1431
    .local v5, "presenceMask":I
    iget-object v11, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v12, v2, 0x2

    aget v11, v11, v12

    .line 1432
    .local v11, "presenceMaskAndOffset":I
    const v12, 0xfffff

    and-int v13, v11, v12

    .line 1433
    .local v13, "presenceOrCachedSizeFieldOffset":I
    const/16 v14, 0x11

    const/16 v16, 0x1

    if-gt v9, v14, :cond_2

    .line 1438
    if-eq v13, v3, :cond_1

    .line 1439
    move v3, v13

    .line 1441
    if-ne v3, v12, :cond_0

    .line 1442
    move v12, v4

    move v14, v5

    const/4 v4, 0x0

    goto :goto_1

    .line 1443
    :cond_0
    move v12, v4

    move v14, v5

    .end local v4    # "currentPresenceField":I
    .end local v5    # "presenceMask":I
    .local v12, "currentPresenceField":I
    .local v14, "presenceMask":I
    int-to-long v4, v3

    invoke-virtual {v6, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :goto_1
    nop

    .end local v12    # "currentPresenceField":I
    .restart local v4    # "currentPresenceField":I
    goto :goto_2

    .line 1438
    .end local v14    # "presenceMask":I
    .restart local v5    # "presenceMask":I
    :cond_1
    move v12, v4

    move v14, v5

    .line 1446
    .end local v5    # "presenceMask":I
    .restart local v14    # "presenceMask":I
    :goto_2
    ushr-int/lit8 v5, v11, 0x14

    shl-int v5, v16, v5

    .end local v14    # "presenceMask":I
    .restart local v5    # "presenceMask":I
    goto :goto_3

    .line 1433
    :cond_2
    move v12, v4

    move v14, v5

    .line 1449
    :goto_3
    move v14, v7

    move/from16 v17, v8

    .end local v7    # "size":I
    .end local v8    # "typeAndOffset":I
    .local v14, "size":I
    .local v17, "typeAndOffset":I
    invoke-static/range {v17 .. v17}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v7

    .line 1452
    .local v7, "offset":J
    sget-object v12, Lcom/google/protobuf/FieldType;->DOUBLE_LIST_PACKED:Lcom/google/protobuf/FieldType;

    .line 1451
    invoke-virtual {v12}, Lcom/google/protobuf/FieldType;->id()I

    move-result v12

    if-lt v9, v12, :cond_3

    sget-object v12, Lcom/google/protobuf/FieldType;->SINT64_LIST_PACKED:Lcom/google/protobuf/FieldType;

    .line 1452
    invoke-virtual {v12}, Lcom/google/protobuf/FieldType;->id()I

    move-result v12

    if-gt v9, v12, :cond_3

    .line 1453
    move v12, v13

    goto :goto_4

    .line 1454
    :cond_3
    const/4 v12, 0x0

    :goto_4
    nop

    .line 1456
    .local v12, "cachedSizeOffset":I
    const/4 v15, 0x0

    move/from16 v18, v13

    move/from16 v19, v14

    .end local v13    # "presenceOrCachedSizeFieldOffset":I
    .end local v14    # "size":I
    .local v18, "presenceOrCachedSizeFieldOffset":I
    .local v19, "size":I
    const-wide/16 v13, 0x0

    packed-switch v9, :pswitch_data_0

    goto/16 :goto_7

    .line 1991
    :pswitch_0
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1992
    nop

    .line 1995
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/protobuf/MessageLite;

    .line 1996
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    .line 1993
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeGroupSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .local v13, "size":I
    goto/16 :goto_8

    .line 1986
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_1
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1987
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1981
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1982
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1976
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_3
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v15

    if-eqz v15, :cond_23

    .line 1977
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1971
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_4
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1972
    const/4 v13, 0x0

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1966
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_5
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1967
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1961
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_6
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1962
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1954
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_7
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1955
    nop

    .line 1957
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/protobuf/ByteString;

    .line 1956
    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1948
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_8
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1949
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1950
    .local v13, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)I

    move-result v14

    add-int v13, v19, v14

    .line 1951
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1938
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_9
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1939
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1940
    .local v13, "value":Ljava/lang/Object;
    instance-of v14, v13, Lcom/google/protobuf/ByteString;

    if-eqz v14, :cond_4

    .line 1941
    move-object v14, v13

    check-cast v14, Lcom/google/protobuf/ByteString;

    invoke-static {v10, v14}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v14

    add-int v14, v19, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto :goto_5

    .line 1943
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :cond_4
    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    invoke-static {v10, v14}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v14

    add-int v14, v19, v14

    .line 1945
    .end local v13    # "value":Ljava/lang/Object;
    .end local v19    # "size":I
    .restart local v14    # "size":I
    :goto_5
    move v7, v14

    goto/16 :goto_8

    .line 1933
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_a
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1934
    move/from16 v13, v16

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .local v13, "size":I
    goto/16 :goto_8

    .line 1928
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_b
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1929
    const/4 v13, 0x0

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1923
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_c
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v15

    if-eqz v15, :cond_23

    .line 1924
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1918
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_d
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1919
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofIntAt(Ljava/lang/Object;J)I

    move-result v13

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1913
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_e
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1914
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1908
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_f
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1909
    invoke-static {v1, v7, v8}, Lcom/google/protobuf/MessageSchema;->oneofLongAt(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1903
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_10
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1904
    invoke-static {v10, v15}, Lcom/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1898
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_11
    invoke-direct {v0, v1, v10, v2}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1899
    const-wide/16 v13, 0x0

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1893
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_12
    iget-object v13, v0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    .line 1895
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v14

    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMapFieldDefaultEntry(I)Ljava/lang/Object;

    move-result-object v15

    .line 1894
    invoke-interface {v13, v10, v14, v15}, Lcom/google/protobuf/MapFieldSchema;->getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v13

    add-int v13, v19, v13

    .line 1896
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1885
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_13
    nop

    .line 1888
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1889
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    .line 1886
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeGroupList(ILjava/util/List;Lcom/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    .line 1890
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1870
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_14
    nop

    .line 1872
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1871
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeSInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1873
    .local v13, "fieldSize":I
    if-lez v13, :cond_23

    .line 1874
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_5

    .line 1875
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1877
    :cond_5
    nop

    .line 1878
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1879
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1854
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_15
    nop

    .line 1856
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1855
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeSInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1857
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1858
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_6

    .line 1859
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1861
    :cond_6
    nop

    .line 1862
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1863
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1838
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_16
    nop

    .line 1840
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1839
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1841
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1842
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_7

    .line 1843
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1845
    :cond_7
    nop

    .line 1846
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1847
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1822
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_17
    nop

    .line 1824
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1823
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1825
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1826
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_8

    .line 1827
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1829
    :cond_8
    nop

    .line 1830
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1831
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1806
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_18
    nop

    .line 1808
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1807
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeEnumListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1809
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1810
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_9

    .line 1811
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1813
    :cond_9
    nop

    .line 1814
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1815
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1790
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_19
    nop

    .line 1792
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1791
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeUInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1793
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1794
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_a

    .line 1795
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1797
    :cond_a
    nop

    .line 1798
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1799
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1774
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1a
    nop

    .line 1776
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1775
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeBoolListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1777
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1778
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_b

    .line 1779
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1781
    :cond_b
    nop

    .line 1782
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1783
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1758
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1b
    nop

    .line 1760
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1759
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1761
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1762
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_c

    .line 1763
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1765
    :cond_c
    nop

    .line 1766
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1767
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1742
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1c
    nop

    .line 1744
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1743
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1745
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1746
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_d

    .line 1747
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1749
    :cond_d
    nop

    .line 1750
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1751
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1726
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1d
    nop

    .line 1728
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1727
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeInt32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1729
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1730
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_e

    .line 1731
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1733
    :cond_e
    nop

    .line 1734
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1735
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1710
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1e
    nop

    .line 1712
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1711
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeUInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1713
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1714
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_f

    .line 1715
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1717
    :cond_f
    nop

    .line 1718
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1719
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1694
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_1f
    nop

    .line 1696
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1695
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeInt64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1697
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1698
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_10

    .line 1699
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1701
    :cond_10
    nop

    .line 1702
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1703
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1678
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_20
    nop

    .line 1680
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1679
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1681
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1682
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_11

    .line 1683
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1685
    :cond_11
    nop

    .line 1686
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1687
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1662
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_21
    nop

    .line 1664
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1663
    invoke-static {v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64ListNoTag(Ljava/util/List;)I

    move-result v13

    .line 1665
    .restart local v13    # "fieldSize":I
    if-lez v13, :cond_23

    .line 1666
    iget-boolean v14, v0, Lcom/google/protobuf/MessageSchema;->useCachedSizeField:Z

    if-eqz v14, :cond_12

    .line 1667
    int-to-long v14, v12

    invoke-virtual {v6, v1, v14, v15, v13}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 1669
    :cond_12
    nop

    .line 1670
    invoke-static {v10}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v14

    .line 1671
    invoke-static {v13}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v15

    add-int/2addr v14, v15

    add-int/2addr v14, v13

    add-int v14, v19, v14

    move v7, v14

    .end local v19    # "size":I
    .restart local v14    # "size":I
    goto/16 :goto_8

    .line 1656
    .end local v13    # "fieldSize":I
    .end local v14    # "size":I
    .restart local v19    # "size":I
    :pswitch_22
    nop

    .line 1658
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1657
    const/4 v14, 0x0

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeSInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1659
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1651
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_23
    const/4 v14, 0x0

    .line 1653
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1652
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeSInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1654
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1646
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_24
    const/4 v14, 0x0

    .line 1648
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1647
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1649
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1641
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_25
    const/4 v14, 0x0

    .line 1643
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1642
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1644
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1636
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_26
    const/4 v14, 0x0

    .line 1638
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1637
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeEnumList(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1639
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1631
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_27
    const/4 v14, 0x0

    .line 1633
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1632
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeUInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1634
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1626
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_28
    nop

    .line 1628
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1627
    invoke-static {v10, v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeByteStringList(ILjava/util/List;)I

    move-result v13

    add-int v13, v19, v13

    .line 1629
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1621
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_29
    nop

    .line 1623
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    .line 1622
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeMessageList(ILjava/util/List;Lcom/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    .line 1624
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1617
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2a
    nop

    .line 1618
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-static {v10, v13}, Lcom/google/protobuf/SchemaUtil;->computeSizeStringList(ILjava/util/List;)I

    move-result v13

    add-int v13, v19, v13

    .line 1619
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1612
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2b
    nop

    .line 1614
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1613
    const/4 v14, 0x0

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeBoolList(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1615
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1607
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2c
    const/4 v14, 0x0

    .line 1609
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1608
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1610
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1602
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2d
    const/4 v14, 0x0

    .line 1604
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1603
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1605
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1597
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2e
    const/4 v14, 0x0

    .line 1599
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1598
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeInt32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1600
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1592
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_2f
    const/4 v14, 0x0

    .line 1594
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1593
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeUInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1595
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1587
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_30
    const/4 v14, 0x0

    .line 1589
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1588
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeInt64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1590
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1582
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_31
    const/4 v14, 0x0

    .line 1584
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1583
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed32List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1585
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1577
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_32
    const/4 v14, 0x0

    .line 1579
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    .line 1578
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeFixed64List(ILjava/util/List;Z)I

    move-result v13

    add-int v13, v19, v13

    .line 1580
    .end local v19    # "size":I
    .restart local v13    # "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1567
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_33
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1569
    nop

    .line 1572
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/protobuf/MessageLite;

    .line 1573
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    .line 1570
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeGroupSize(ILcom/google/protobuf/MessageLite;Lcom/google/protobuf/Schema;)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto/16 :goto_8

    .line 1561
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_34
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_13

    .line 1563
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeSInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .local v0, "size":I
    goto/16 :goto_8

    .line 1561
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_13
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1555
    :pswitch_35
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_14

    .line 1557
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Lcom/google/protobuf/CodedOutputStream;->computeSInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1555
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_14
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1549
    :pswitch_36
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v15

    if-eqz v15, :cond_15

    .line 1551
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1549
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_15
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1543
    :pswitch_37
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_16

    .line 1545
    const/4 v14, 0x0

    invoke-static {v10, v14}, Lcom/google/protobuf/CodedOutputStream;->computeSFixed32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1543
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_16
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1537
    :pswitch_38
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_17

    .line 1539
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Lcom/google/protobuf/CodedOutputStream;->computeEnumSize(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1537
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_17
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1531
    :pswitch_39
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_18

    .line 1533
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1531
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_18
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1524
    :pswitch_3a
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_19

    .line 1526
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/ByteString;

    .line 1527
    .local v0, "value":Lcom/google/protobuf/ByteString;
    invoke-static {v10, v0}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v13

    add-int v0, v19, v13

    .line 1528
    .end local v19    # "size":I
    .local v0, "size":I
    move v7, v0

    move-object/from16 v0, p0

    goto/16 :goto_8

    .line 1524
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_19
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1517
    :pswitch_3b
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1519
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v13

    .line 1520
    .local v13, "value":Ljava/lang/Object;
    invoke-direct {v0, v2}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v14

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/SchemaUtil;->computeSizeMessage(ILjava/lang/Object;Lcom/google/protobuf/Schema;)I

    move-result v14

    add-int v13, v19, v14

    .line 1521
    .end local v19    # "size":I
    .local v13, "size":I
    move v7, v13

    goto/16 :goto_8

    .line 1506
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :pswitch_3c
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_1b

    .line 1508
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    .line 1509
    .local v0, "value":Ljava/lang/Object;
    instance-of v13, v0, Lcom/google/protobuf/ByteString;

    if-eqz v13, :cond_1a

    .line 1510
    move-object v13, v0

    check-cast v13, Lcom/google/protobuf/ByteString;

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeBytesSize(ILcom/google/protobuf/ByteString;)I

    move-result v13

    add-int v13, v19, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto :goto_6

    .line 1512
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :cond_1a
    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeStringSize(ILjava/lang/String;)I

    move-result v13

    add-int v13, v19, v13

    .line 1514
    .end local v0    # "value":Ljava/lang/Object;
    .end local v19    # "size":I
    .restart local v13    # "size":I
    :goto_6
    move-object/from16 v0, p0

    move v7, v13

    goto/16 :goto_8

    .line 1506
    .end local v13    # "size":I
    .restart local v19    # "size":I
    :cond_1b
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1500
    :pswitch_3d
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_1c

    .line 1502
    const/4 v13, 0x1

    invoke-static {v10, v13}, Lcom/google/protobuf/CodedOutputStream;->computeBoolSize(IZ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .local v0, "size":I
    goto/16 :goto_8

    .line 1500
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_1c
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1494
    :pswitch_3e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_1d

    .line 1496
    const/4 v14, 0x0

    invoke-static {v10, v14}, Lcom/google/protobuf/CodedOutputStream;->computeFixed32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1494
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_1d
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1488
    :pswitch_3f
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v15

    if-eqz v15, :cond_1e

    .line 1490
    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeFixed64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1488
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_1e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_7

    .line 1482
    :pswitch_40
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_1f

    .line 1484
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-static {v10, v0}, Lcom/google/protobuf/CodedOutputStream;->computeInt32Size(II)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto/16 :goto_8

    .line 1482
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_1f
    move-object/from16 v0, p0

    goto/16 :goto_7

    .line 1476
    :pswitch_41
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_20

    .line 1478
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeUInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_8

    .line 1476
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_20
    move-object/from16 v0, p0

    goto :goto_7

    .line 1470
    :pswitch_42
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_21

    .line 1472
    invoke-virtual {v6, v1, v7, v8}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v13

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeInt64Size(IJ)I

    move-result v0

    add-int v0, v19, v0

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_8

    .line 1470
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_21
    move-object/from16 v0, p0

    goto :goto_7

    .line 1464
    :pswitch_43
    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_22

    .line 1466
    invoke-static {v10, v15}, Lcom/google/protobuf/CodedOutputStream;->computeFloatSize(IF)I

    move-result v0

    add-int v0, v19, v0

    move-object/from16 v1, p1

    move v7, v0

    move-object/from16 v0, p0

    .end local v19    # "size":I
    .restart local v0    # "size":I
    goto :goto_8

    .line 1464
    .end local v0    # "size":I
    .restart local v19    # "size":I
    :cond_22
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_7

    .line 1458
    :pswitch_44
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result v13

    if-eqz v13, :cond_23

    .line 1460
    const-wide/16 v13, 0x0

    invoke-static {v10, v13, v14}, Lcom/google/protobuf/CodedOutputStream;->computeDoubleSize(ID)I

    move-result v13

    add-int v13, v19, v13

    move v7, v13

    .end local v19    # "size":I
    .restart local v13    # "size":I
    goto :goto_8

    .line 1425
    .end local v5    # "presenceMask":I
    .end local v7    # "offset":J
    .end local v9    # "fieldType":I
    .end local v10    # "number":I
    .end local v11    # "presenceMaskAndOffset":I
    .end local v12    # "cachedSizeOffset":I
    .end local v13    # "size":I
    .end local v17    # "typeAndOffset":I
    .end local v18    # "presenceOrCachedSizeFieldOffset":I
    .restart local v19    # "size":I
    :cond_23
    :goto_7
    move/from16 v7, v19

    .end local v19    # "size":I
    .local v7, "size":I
    :goto_8
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_0

    :cond_24
    move v12, v4

    move/from16 v19, v7

    .line 2004
    .end local v2    # "i":I
    .end local v4    # "currentPresenceField":I
    .end local v7    # "size":I
    .local v12, "currentPresenceField":I
    .restart local v19    # "size":I
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-direct {v0, v2, v1}, Lcom/google/protobuf/MessageSchema;->getUnknownFieldsSerializedSize(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v2

    add-int v7, v19, v2

    .line 2006
    .end local v19    # "size":I
    .restart local v7    # "size":I
    iget-boolean v2, v0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v2, :cond_25

    .line 2007
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v2, v1}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/protobuf/FieldSet;->getSerializedSize()I

    move-result v2

    add-int/2addr v7, v2

    .line 2010
    :cond_25
    return v7

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public hashCode(Ljava/lang/Object;)I
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    .line 985
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const/4 v0, 0x0

    .line 986
    .local v0, "hashCode":I
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    .line 987
    .local v1, "bufferLength":I
    const/4 v2, 0x0

    .local v2, "pos":I
    :goto_0
    if-ge v2, v1, :cond_3

    .line 988
    invoke-direct {p0, v2}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 989
    .local v3, "typeAndOffset":I
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v4

    .line 992
    .local v4, "type":I
    const/16 v5, 0x32

    if-le v4, v5, :cond_0

    const/16 v5, 0x45

    if-ge v4, v5, :cond_0

    .line 993
    goto/16 :goto_1

    .line 995
    :cond_0
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    .line 996
    .local v5, "offset":J
    packed-switch v4, :pswitch_data_0

    goto/16 :goto_1

    .line 1104
    :pswitch_0
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1105
    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1101
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_1
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1102
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1061
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_2
    const/16 v7, 0x25

    .line 1062
    .local v7, "protoHash":I
    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    .line 1063
    .local v8, "submessage":Ljava/lang/Object;
    if-eqz v8, :cond_1

    .line 1064
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v7

    .line 1066
    :cond_1
    mul-int/lit8 v9, v0, 0x35

    add-int/2addr v9, v7

    .line 1067
    .end local v0    # "hashCode":I
    .local v9, "hashCode":I
    move v0, v9

    goto/16 :goto_1

    .line 1056
    .end local v7    # "protoHash":I
    .end local v8    # "submessage":Ljava/lang/Object;
    .end local v9    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_3
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1057
    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1053
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_4
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1054
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1050
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_5
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1051
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1047
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_6
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1048
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1044
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_7
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1045
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1041
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_8
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1042
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1038
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_9
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1039
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1029
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_a
    const/16 v7, 0x25

    .line 1030
    .local v7, "protoHash":I
    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    .line 1031
    .restart local v8    # "submessage":Ljava/lang/Object;
    if-eqz v8, :cond_2

    .line 1032
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v7

    .line 1034
    :cond_2
    mul-int/lit8 v9, v0, 0x35

    add-int/2addr v9, v7

    .line 1035
    .end local v0    # "hashCode":I
    .restart local v9    # "hashCode":I
    move v0, v9

    goto/16 :goto_1

    .line 1025
    .end local v7    # "protoHash":I
    .end local v8    # "submessage":Ljava/lang/Object;
    .end local v9    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_b
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v8

    add-int/2addr v7, v8

    .line 1026
    .end local v0    # "hashCode":I
    .local v7, "hashCode":I
    move v0, v7

    goto/16 :goto_1

    .line 1022
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_c
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getBoolean(Ljava/lang/Object;J)Z

    move-result v8

    invoke-static {v8}, Lcom/google/protobuf/Internal;->hashBoolean(Z)I

    move-result v8

    add-int/2addr v7, v8

    .line 1023
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1019
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_d
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1020
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1016
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_e
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1017
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1013
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_f
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1014
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1010
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_10
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1011
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1007
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_11
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1008
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 1004
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_12
    mul-int/lit8 v7, v0, 0x35

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getFloat(Ljava/lang/Object;J)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v8

    add-int/2addr v7, v8

    .line 1005
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    goto :goto_1

    .line 998
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :pswitch_13
    mul-int/lit8 v7, v0, 0x35

    .line 1001
    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getDouble(Ljava/lang/Object;J)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v8

    .line 1000
    invoke-static {v8, v9}, Lcom/google/protobuf/Internal;->hashLong(J)I

    move-result v8

    add-int/2addr v7, v8

    .line 1002
    .end local v0    # "hashCode":I
    .restart local v7    # "hashCode":I
    move v0, v7

    .line 987
    .end local v3    # "typeAndOffset":I
    .end local v4    # "type":I
    .end local v5    # "offset":J
    .end local v7    # "hashCode":I
    .restart local v0    # "hashCode":I
    :goto_1
    add-int/lit8 v2, v2, 0x3

    goto/16 :goto_0

    .line 1115
    .end local v2    # "pos":I
    :cond_3
    iget v2, p0, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    .local v2, "i":I
    :goto_2
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->intArray:[I

    array-length v3, v3

    if-ge v2, v3, :cond_5

    .line 1116
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v3, v3, v2

    .line 1120
    .local v3, "pos":I
    const/4 v4, 0x0

    invoke-direct {p0, p1, v4, v3}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1121
    goto :goto_3

    .line 1127
    :cond_4
    mul-int/lit8 v4, v0, 0x35

    .line 1128
    invoke-direct {p0, v3}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v5

    invoke-static {v5}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v5

    invoke-static {p1, v5, v6}, Lcom/google/protobuf/UnsafeUtil;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    add-int/2addr v4, v5

    move v0, v4

    .line 1115
    .end local v3    # "pos":I
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1131
    .end local v2    # "i":I
    :cond_5
    mul-int/lit8 v2, v0, 0x35

    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v3, p1}, Lcom/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    .line 1133
    .end local v0    # "hashCode":I
    .local v2, "hashCode":I
    iget-boolean v0, p0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_6

    .line 1134
    mul-int/lit8 v0, v2, 0x35

    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v3, p1}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/protobuf/FieldSet;->hashCode()I

    move-result v3

    add-int v2, v0, v3

    .line 1137
    :cond_6
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 4433
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const v0, 0xfffff

    .line 4434
    .local v0, "currentPresenceFieldOffset":I
    const/4 v1, 0x0

    .line 4435
    .local v1, "currentPresenceField":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v3, p0, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ge v2, v3, :cond_5

    .line 4436
    iget-object v3, p0, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v8, v3, v2

    .line 4437
    .local v8, "pos":I
    invoke-direct {p0, v8}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v3

    .line 4439
    .local v3, "typeAndOffset":I
    iget-object v6, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v7, v8, 0x2

    aget v12, v6, v7

    .line 4440
    .local v12, "presenceMaskAndOffset":I
    const v6, 0xfffff

    and-int v13, v12, v6

    .line 4441
    .local v13, "presenceFieldOffset":I
    ushr-int/lit8 v7, v12, 0x14

    shl-int v11, v4, v7

    .line 4442
    .local v11, "presenceMask":I
    if-eq v13, v0, :cond_1

    .line 4443
    move v0, v13

    .line 4444
    if-eq v0, v6, :cond_0

    .line 4445
    sget-object v4, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    int-to-long v6, v13

    invoke-virtual {v4, p1, v6, v7}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v1

    move v9, v0

    move v10, v1

    goto :goto_1

    .line 4444
    :cond_0
    move v9, v0

    move v10, v1

    goto :goto_1

    .line 4442
    :cond_1
    move v9, v0

    move v10, v1

    .line 4449
    .end local v0    # "currentPresenceFieldOffset":I
    .end local v1    # "currentPresenceField":I
    .local v9, "currentPresenceFieldOffset":I
    .local v10, "currentPresenceField":I
    :goto_1
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->isRequired(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4450
    move-object v6, p0

    move-object v7, p1

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .local v7, "message":Ljava/lang/Object;, "TT;"
    invoke-direct/range {v6 .. v11}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p1

    if-nez p1, :cond_3

    .line 4452
    return v5

    .line 4449
    .end local v7    # "message":Ljava/lang/Object;, "TT;"
    .restart local p1    # "message":Ljava/lang/Object;, "TT;"
    :cond_2
    move-object v6, p0

    move-object v7, p1

    .line 4459
    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .restart local v7    # "message":Ljava/lang/Object;, "TT;"
    :cond_3
    invoke-static {v3}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_2

    .line 4476
    :sswitch_0
    invoke-direct {p0, v8}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result p1

    invoke-direct {p0, v7, p1, v8}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 4477
    invoke-direct {p0, v8}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object p1

    invoke-static {v7, v3, p1}, Lcom/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/google/protobuf/Schema;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 4478
    return v5

    .line 4482
    :sswitch_1
    invoke-direct {p0, v7, v3, v8}, Lcom/google/protobuf/MessageSchema;->isMapInitialized(Ljava/lang/Object;II)Z

    move-result p1

    if-nez p1, :cond_4

    .line 4483
    return v5

    .line 4470
    :sswitch_2
    invoke-direct {p0, v7, v3, v8}, Lcom/google/protobuf/MessageSchema;->isListInitialized(Ljava/lang/Object;II)Z

    move-result p1

    if-nez p1, :cond_4

    .line 4471
    return v5

    .line 4462
    :sswitch_3
    invoke-direct/range {v6 .. v11}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;IIII)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 4464
    invoke-direct {p0, v8}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object p1

    invoke-static {v7, v3, p1}, Lcom/google/protobuf/MessageSchema;->isInitialized(Ljava/lang/Object;ILcom/google/protobuf/Schema;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 4465
    return v5

    .line 4435
    .end local v3    # "typeAndOffset":I
    .end local v8    # "pos":I
    .end local v11    # "presenceMask":I
    .end local v12    # "presenceMaskAndOffset":I
    .end local v13    # "presenceFieldOffset":I
    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    move-object p1, v7

    move v0, v9

    move v1, v10

    goto/16 :goto_0

    .end local v7    # "message":Ljava/lang/Object;, "TT;"
    .end local v9    # "currentPresenceFieldOffset":I
    .end local v10    # "currentPresenceField":I
    .restart local v0    # "currentPresenceFieldOffset":I
    .restart local v1    # "currentPresenceField":I
    .restart local p1    # "message":Ljava/lang/Object;, "TT;"
    :cond_5
    move-object v6, p0

    move-object v7, p1

    .line 4491
    .end local v2    # "i":I
    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .restart local v7    # "message":Ljava/lang/Object;, "TT;"
    iget-boolean p1, v6, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz p1, :cond_6

    .line 4492
    iget-object p1, v6, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {p1, v7}, Lcom/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/protobuf/FieldSet;->isInitialized()Z

    move-result p1

    if-nez p1, :cond_6

    .line 4493
    return v5

    .line 4497
    :cond_6
    return v4

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_3
        0x11 -> :sswitch_3
        0x1b -> :sswitch_2
        0x31 -> :sswitch_2
        0x32 -> :sswitch_1
        0x3c -> :sswitch_0
        0x44 -> :sswitch_0
    .end sparse-switch
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 4260
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p1}, Lcom/google/protobuf/MessageSchema;->isMutable(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4261
    return-void

    .line 4266
    :cond_0
    instance-of v0, p1, Lcom/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_1

    .line 4267
    move-object v0, p1

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite;

    .line 4268
    .local v0, "generatedMessage":Lcom/google/protobuf/GeneratedMessageLite;, "Lcom/google/protobuf/GeneratedMessageLite<**>;"
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->clearMemoizedSerializedSize()V

    .line 4269
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->clearMemoizedHashCode()V

    .line 4270
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->markImmutable()V

    .line 4273
    .end local v0    # "generatedMessage":Lcom/google/protobuf/GeneratedMessageLite;, "Lcom/google/protobuf/GeneratedMessageLite<**>;"
    :cond_1
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v0, v0

    .line 4274
    .local v0, "bufferLength":I
    const/4 v1, 0x0

    .local v1, "pos":I
    :goto_0
    if-ge v1, v0, :cond_3

    .line 4275
    invoke-direct {p0, v1}, Lcom/google/protobuf/MessageSchema;->typeAndOffsetAt(I)I

    move-result v2

    .line 4276
    .local v2, "typeAndOffset":I
    invoke-static {v2}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v3

    .line 4277
    .local v3, "offset":J
    invoke-static {v2}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v5

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 4286
    :pswitch_1
    invoke-direct {p0, v1}, Lcom/google/protobuf/MessageSchema;->numberAt(I)I

    move-result v5

    invoke-direct {p0, p1, v5, v1}, Lcom/google/protobuf/MessageSchema;->isOneofPresent(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 4287
    invoke-direct {p0, v1}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v5

    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    goto :goto_1

    .line 4326
    :pswitch_2
    sget-object v5, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 4327
    .local v5, "mapField":Ljava/lang/Object;
    if-eqz v5, :cond_2

    .line 4328
    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    iget-object v7, p0, Lcom/google/protobuf/MessageSchema;->mapFieldSchema:Lcom/google/protobuf/MapFieldSchema;

    invoke-interface {v7, v5}, Lcom/google/protobuf/MapFieldSchema;->toImmutable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, p1, v3, v4, v7}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_1

    .line 4322
    .end local v5    # "mapField":Ljava/lang/Object;
    :pswitch_3
    iget-object v5, p0, Lcom/google/protobuf/MessageSchema;->listFieldSchema:Lcom/google/protobuf/ListFieldSchema;

    invoke-interface {v5, p1, v3, v4}, Lcom/google/protobuf/ListFieldSchema;->makeImmutableListAt(Ljava/lang/Object;J)V

    .line 4323
    goto :goto_1

    .line 4280
    :pswitch_4
    invoke-direct {p0, p1, v1}, Lcom/google/protobuf/MessageSchema;->isFieldPresent(Ljava/lang/Object;I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 4281
    invoke-direct {p0, v1}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v5

    sget-object v6, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Lcom/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 4274
    .end local v2    # "typeAndOffset":I
    .end local v3    # "offset":J
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    .line 4334
    .end local v1    # "pos":I
    :cond_3
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v1, p1}, Lcom/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4335
    iget-boolean v1, p0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v1, :cond_4

    .line 4336
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-virtual {v1, p1}, Lcom/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 4338
    :cond_4
    return-void

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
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
        :pswitch_1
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

.method public mergeFrom(Ljava/lang/Object;Lcom/google/protobuf/Reader;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .locals 6
    .param p2, "reader"    # Lcom/google/protobuf/Reader;
    .param p3, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "reader",
            "extensionRegistry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Reader;",
            "Lcom/google/protobuf/ExtensionRegistryLite;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2900
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-static {p3}, Lcom/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2901
    invoke-static {p1}, Lcom/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 2902
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    iget-object v2, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "reader":Lcom/google/protobuf/Reader;
    .end local p3    # "extensionRegistry":Lcom/google/protobuf/ExtensionRegistryLite;
    .local v3, "message":Ljava/lang/Object;, "TT;"
    .local v4, "reader":Lcom/google/protobuf/Reader;
    .local v5, "extensionRegistry":Lcom/google/protobuf/ExtensionRegistryLite;
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->mergeFromHelper(Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/google/protobuf/Reader;Lcom/google/protobuf/ExtensionRegistryLite;)V

    .line 2903
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "other"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    .line 1142
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    .local p2, "other":Ljava/lang/Object;, "TT;"
    invoke-static {p1}, Lcom/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 1143
    invoke-static {p2}, Lcom/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1144
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 1146
    invoke-direct {p0, p1, p2, v0}, Lcom/google/protobuf/MessageSchema;->mergeSingleField(Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 1144
    add-int/lit8 v0, v0, 0x3

    goto :goto_0

    .line 1149
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/google/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1151
    iget-boolean v0, p0, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_1

    .line 1152
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->extensionSchema:Lcom/google/protobuf/ExtensionSchema;

    invoke-static {v0, p1, p2}, Lcom/google/protobuf/SchemaUtil;->mergeExtensions(Lcom/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1154
    :cond_1
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/google/protobuf/ArrayDecoders$Registers;)V
    .locals 7
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "data",
            "position",
            "limit",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BII",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 4255
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .end local p1    # "message":Ljava/lang/Object;, "TT;"
    .end local p2    # "data":[B
    .end local p3    # "position":I
    .end local p4    # "limit":I
    .end local p5    # "registers":Lcom/google/protobuf/ArrayDecoders$Registers;
    .local v1, "message":Ljava/lang/Object;, "TT;"
    .local v2, "data":[B
    .local v3, "position":I
    .local v4, "limit":I
    .local v6, "registers":Lcom/google/protobuf/ArrayDecoders$Registers;
    invoke-virtual/range {v0 .. v6}, Lcom/google/protobuf/MessageSchema;->parseMessage(Ljava/lang/Object;[BIIILcom/google/protobuf/ArrayDecoders$Registers;)I

    .line 4256
    return-void
.end method

.method public newInstance()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 799
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    iget-object v0, p0, Lcom/google/protobuf/MessageSchema;->newInstanceSchema:Lcom/google/protobuf/NewInstanceSchema;

    iget-object v1, p0, Lcom/google/protobuf/MessageSchema;->defaultInstance:Lcom/google/protobuf/MessageLite;

    invoke-interface {v0, v1}, Lcom/google/protobuf/NewInstanceSchema;->newInstance(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method parseMessage(Ljava/lang/Object;[BIIILcom/google/protobuf/ArrayDecoders$Registers;)I
    .locals 31
    .param p2, "data"    # [B
    .param p3, "position"    # I
    .param p4, "limit"    # I
    .param p5, "endDelimited"    # I
    .param p6, "registers"    # Lcom/google/protobuf/ArrayDecoders$Registers;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "message",
            "data",
            "position",
            "limit",
            "endDelimited",
            "registers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BIII",
            "Lcom/google/protobuf/ArrayDecoders$Registers;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3883
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->checkMutable(Ljava/lang/Object;)V

    .line 3884
    sget-object v9, Lcom/google/protobuf/MessageSchema;->UNSAFE:Lsun/misc/Unsafe;

    .line 3885
    .local v9, "unsafe":Lsun/misc/Unsafe;
    const v3, 0xfffff

    .line 3886
    .local v3, "currentPresenceFieldOffset":I
    const/4 v5, 0x0

    .line 3887
    .local v5, "currentPresenceField":I
    const/4 v6, 0x0

    .line 3888
    .local v6, "tag":I
    const/4 v8, -0x1

    .line 3889
    .local v8, "oldNumber":I
    const/4 v10, 0x0

    move v11, v10

    move v10, v5

    move v5, v8

    move v8, v3

    move/from16 v3, p3

    .line 3890
    .end local p3    # "position":I
    .local v3, "position":I
    .local v5, "oldNumber":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "currentPresenceField":I
    .local v11, "pos":I
    :goto_0
    if-ge v3, v4, :cond_25

    .line 3891
    add-int/lit8 v13, v3, 0x1

    .end local v3    # "position":I
    .local v13, "position":I
    aget-byte v3, v2, v3

    .line 3892
    .end local v6    # "tag":I
    .local v3, "tag":I
    if-gez v3, :cond_0

    .line 3893
    invoke-static {v3, v2, v13, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32(I[BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v13

    .line 3894
    iget v3, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    move/from16 v28, v13

    move v13, v3

    move/from16 v3, v28

    goto :goto_1

    .line 3892
    :cond_0
    move/from16 v28, v13

    move v13, v3

    move/from16 v3, v28

    .line 3896
    .local v3, "position":I
    .local v13, "tag":I
    :goto_1
    ushr-int/lit8 v14, v13, 0x3

    .line 3897
    .local v14, "number":I
    and-int/lit8 v6, v13, 0x7

    .line 3898
    .local v6, "wireType":I
    if-le v14, v5, :cond_1

    .line 3899
    const p3, 0xfffff

    div-int/lit8 v12, v11, 0x3

    invoke-direct {v0, v14, v12}, Lcom/google/protobuf/MessageSchema;->positionForFieldNumber(II)I

    move-result v11

    move v12, v11

    goto :goto_2

    .line 3901
    :cond_1
    const p3, 0xfffff

    invoke-direct {v0, v14}, Lcom/google/protobuf/MessageSchema;->positionForFieldNumber(I)I

    move-result v11

    move v12, v11

    .line 3903
    .end local v11    # "pos":I
    .local v12, "pos":I
    :goto_2
    move/from16 v16, v14

    .line 3904
    .end local v5    # "oldNumber":I
    .local v16, "oldNumber":I
    const/4 v5, -0x1

    if-ne v12, v5, :cond_2

    .line 3906
    const/4 v5, 0x0

    move v2, v3

    move v12, v5

    move v11, v6

    move-object/from16 v25, v9

    move/from16 v24, v10

    move v5, v13

    move v10, v14

    move-object v9, v0

    .end local v12    # "pos":I
    .local v5, "pos":I
    goto/16 :goto_c

    .line 3908
    .end local v5    # "pos":I
    .restart local v12    # "pos":I
    :cond_2
    iget-object v5, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v11, v12, 0x1

    aget v11, v5, v11

    .line 3909
    .local v11, "typeAndOffset":I
    invoke-static {v11}, Lcom/google/protobuf/MessageSchema;->type(I)I

    move-result v5

    .line 3910
    .local v5, "fieldType":I
    invoke-static {v11}, Lcom/google/protobuf/MessageSchema;->offset(I)J

    move-result-wide v17

    .line 3911
    .local v17, "fieldOffset":J
    const/16 v2, 0x11

    move/from16 v19, v3

    .end local v3    # "position":I
    .local v19, "position":I
    if-gt v5, v2, :cond_17

    .line 3913
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->buffer:[I

    add-int/lit8 v20, v12, 0x2

    aget v20, v2, v20

    .line 3914
    .local v20, "presenceMaskAndOffset":I
    ushr-int/lit8 v2, v20, 0x14

    const/4 v3, 0x1

    shl-int v22, v3, v2

    .line 3915
    .local v22, "presenceMask":I
    and-int v2, v20, p3

    .line 3918
    .local v2, "presenceFieldOffset":I
    const/16 v23, 0x0

    if-eq v2, v8, :cond_5

    .line 3919
    move/from16 v3, p3

    if-eq v8, v3, :cond_3

    .line 3920
    int-to-long v3, v8

    invoke-virtual {v9, v1, v3, v4, v10}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3922
    :cond_3
    move v3, v2

    .line 3926
    .end local v8    # "currentPresenceFieldOffset":I
    .local v3, "currentPresenceFieldOffset":I
    const v4, 0xfffff

    if-ne v2, v4, :cond_4

    .line 3927
    move/from16 p3, v5

    move/from16 v4, v23

    goto :goto_3

    .line 3928
    :cond_4
    move/from16 p3, v5

    .end local v5    # "fieldType":I
    .local p3, "fieldType":I
    int-to-long v4, v2

    invoke-virtual {v9, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :goto_3
    move v10, v3

    move/from16 v24, v4

    .end local v10    # "currentPresenceField":I
    .local v4, "currentPresenceField":I
    goto :goto_4

    .line 3918
    .end local v3    # "currentPresenceFieldOffset":I
    .end local v4    # "currentPresenceField":I
    .end local p3    # "fieldType":I
    .restart local v5    # "fieldType":I
    .restart local v8    # "currentPresenceFieldOffset":I
    .restart local v10    # "currentPresenceField":I
    :cond_5
    move/from16 p3, v5

    .end local v5    # "fieldType":I
    .restart local p3    # "fieldType":I
    move/from16 v24, v10

    move v10, v8

    .line 3930
    .end local v8    # "currentPresenceFieldOffset":I
    .local v10, "currentPresenceFieldOffset":I
    .local v24, "currentPresenceField":I
    :goto_4
    const/4 v3, 0x5

    packed-switch p3, :pswitch_data_0

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v1, "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .local v15, "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local v25, "number":I
    .local p3, "currentPresenceFieldOffset":I
    goto/16 :goto_8

    .line 4061
    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_0
    const/4 v3, 0x3

    if-ne v6, v3, :cond_6

    .line 4062
    move v3, v2

    .end local v2    # "presenceFieldOffset":I
    .local v3, "presenceFieldOffset":I
    invoke-direct {v0, v1, v12}, Lcom/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    .line 4063
    .local v2, "current":Ljava/lang/Object;
    shl-int/lit8 v4, v14, 0x3

    or-int/lit8 v4, v4, 0x4

    .line 4064
    .local v4, "endTag":I
    nop

    .line 4067
    move v5, v3

    .end local v3    # "presenceFieldOffset":I
    .local v5, "presenceFieldOffset":I
    invoke-direct {v0, v12}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v3

    .line 4065
    move v8, v10

    move/from16 v10, p3

    move/from16 p3, v8

    move/from16 v8, v19

    move/from16 v19, v5

    move v5, v8

    move-object v8, v7

    move-object/from16 v25, v9

    move v7, v4

    move v9, v6

    move-object/from16 v4, p2

    move/from16 v6, p4

    .end local v4    # "endTag":I
    .end local v6    # "wireType":I
    .local v5, "position":I
    .local v7, "endTag":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    invoke-static/range {v2 .. v8}, Lcom/google/protobuf/ArrayDecoders;->mergeGroupField(Ljava/lang/Object;Lcom/google/protobuf/Schema;[BIIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4073
    move/from16 v28, v7

    move-object v7, v4

    move/from16 v4, v28

    .end local v5    # "position":I
    .end local v7    # "endTag":I
    .local v3, "position":I
    .restart local v4    # "endTag":I
    invoke-direct {v0, v1, v12, v2}, Lcom/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 4074
    or-int v5, v24, v22

    .line 4075
    .end local v24    # "currentPresenceField":I
    .local v5, "currentPresenceField":I
    move/from16 v4, p4

    move v10, v5

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move-object/from16 v9, v25

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4061
    .end local v3    # "position":I
    .end local v4    # "endTag":I
    .end local v5    # "currentPresenceField":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .local v19, "position":I
    .restart local v24    # "currentPresenceField":I
    .local p3, "fieldType":I
    :cond_6
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-object/from16 v25, v9

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .restart local v3    # "position":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    move-object v2, v8

    move-object v8, v7

    move-object v7, v2

    move-object/from16 v2, v25

    move/from16 v25, v14

    move-object v14, v2

    move v15, v11

    move-object v11, v1

    move-wide/from16 v1, v17

    move/from16 v17, v10

    move v10, v3

    goto/16 :goto_8

    .line 4051
    .end local v3    # "position":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_1
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-object/from16 v25, v9

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .restart local v3    # "position":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_7

    .line 4052
    invoke-static {v7, v3, v8}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v21

    .line 4053
    .end local v3    # "position":I
    .local v21, "position":I
    iget-wide v2, v8, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    .line 4054
    invoke-static {v2, v3}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag64(J)J

    move-result-wide v5

    .line 4053
    move-object v2, v1

    move-wide/from16 v3, v17

    move-object/from16 v1, v25

    .end local v17    # "fieldOffset":J
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v1, "unsafe":Lsun/misc/Unsafe;
    .local v3, "fieldOffset":J
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 4056
    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move-wide v4, v3

    .end local v1    # "unsafe":Lsun/misc/Unsafe;
    .end local v3    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .local v4, "fieldOffset":J
    or-int v3, v24, v22

    .line 4057
    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v3

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v21

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4051
    .end local v2    # "unsafe":Lsun/misc/Unsafe;
    .end local v4    # "fieldOffset":J
    .end local v21    # "position":I
    .local v3, "position":I
    .restart local v17    # "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    :cond_7
    move-wide/from16 v4, v17

    move-object/from16 v2, v25

    .end local v17    # "fieldOffset":J
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v2    # "unsafe":Lsun/misc/Unsafe;
    .restart local v4    # "fieldOffset":J
    move-object v15, v8

    move-object v8, v7

    move-object v7, v15

    move/from16 v17, v10

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v2

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_8

    .line 4042
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_2
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_8

    .line 4043
    invoke-static {v7, v3, v8}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4044
    iget v6, v8, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4045
    invoke-static {v6}, Lcom/google/protobuf/CodedInputStream;->decodeZigZag32(I)I

    move-result v6

    .line 4044
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4046
    or-int v6, v24, v22

    .line 4047
    .end local v24    # "currentPresenceField":I
    .local v6, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v6

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4042
    .end local v6    # "currentPresenceField":I
    .restart local v24    # "currentPresenceField":I
    :cond_8
    move-object v15, v8

    move-object v8, v7

    move-object v7, v15

    move/from16 v17, v10

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v2

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_8

    .line 4023
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_3
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_b

    .line 4024
    invoke-static {v7, v3, v8}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4025
    iget v6, v8, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    .line 4026
    .local v6, "enumValue":I
    move/from16 v17, v3

    .end local v3    # "position":I
    .local v17, "position":I
    invoke-direct {v0, v12}, Lcom/google/protobuf/MessageSchema;->getEnumFieldVerifier(I)Lcom/google/protobuf/Internal$EnumVerifier;

    move-result-object v3

    .line 4027
    .local v3, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    invoke-static {v11}, Lcom/google/protobuf/MessageSchema;->isLegacyEnumIsClosed(I)Z

    move-result v18

    if-eqz v18, :cond_a

    if-eqz v3, :cond_a

    .line 4029
    invoke-interface {v3, v6}, Lcom/google/protobuf/Internal$EnumVerifier;->isInRange(I)Z

    move-result v18

    if-eqz v18, :cond_9

    move-object/from16 v18, v3

    move/from16 v25, v14

    goto :goto_5

    .line 4036
    :cond_9
    move-object/from16 v18, v3

    .end local v3    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .local v18, "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    invoke-static {v1}, Lcom/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v3

    move/from16 v25, v14

    .end local v14    # "number":I
    .local v25, "number":I
    int-to-long v14, v6

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v3, v13, v14}, Lcom/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    .line 4038
    move/from16 v4, p4

    move-object v9, v2

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v17

    move/from16 v10, v24

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4027
    .end local v18    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .end local v25    # "number":I
    .restart local v3    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .restart local v14    # "number":I
    :cond_a
    move-object/from16 v18, v3

    move/from16 v25, v14

    .line 4031
    .end local v3    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .end local v14    # "number":I
    .restart local v18    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .restart local v25    # "number":I
    :goto_5
    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 4032
    or-int v3, v24, v22

    move/from16 v4, p4

    move-object v9, v2

    move v10, v3

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v3, v17

    move/from16 v8, p3

    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    goto/16 :goto_0

    .line 4023
    .end local v6    # "enumValue":I
    .end local v17    # "position":I
    .end local v18    # "enumVerifier":Lcom/google/protobuf/Internal$EnumVerifier;
    .end local v25    # "number":I
    .local v3, "position":I
    .restart local v14    # "number":I
    .restart local v24    # "currentPresenceField":I
    :cond_b
    move/from16 v25, v14

    .end local v14    # "number":I
    .restart local v25    # "number":I
    move-object v14, v8

    move-object v8, v7

    move-object v7, v14

    move-object v14, v2

    move/from16 v17, v10

    move v15, v11

    move-object v11, v1

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_8

    .line 4015
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v14    # "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_4
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move/from16 v25, v14

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v14    # "number":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_c

    .line 4016
    invoke-static {v7, v3, v8}, Lcom/google/protobuf/ArrayDecoders;->decodeBytes([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4017
    iget-object v6, v8, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v2, v1, v4, v5, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 4018
    or-int v6, v24, v22

    .line 4019
    .end local v24    # "currentPresenceField":I
    .local v6, "currentPresenceField":I
    move/from16 v4, p4

    move-object v9, v2

    move v10, v6

    move-object v2, v7

    move-object v7, v8

    move v11, v12

    move v6, v13

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4015
    .end local v6    # "currentPresenceField":I
    .restart local v24    # "currentPresenceField":I
    :cond_c
    move-object v14, v8

    move-object v8, v7

    move-object v7, v14

    move-object v14, v2

    move/from16 v17, v10

    move v15, v11

    move-object v11, v1

    move v10, v3

    move-wide v1, v4

    goto/16 :goto_8

    .line 4004
    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .local v6, "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v14    # "number":I
    .restart local v17    # "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_5
    move v3, v10

    move/from16 v10, p3

    move/from16 p3, v3

    move-object v8, v7

    move/from16 v25, v14

    move-wide/from16 v4, v17

    move/from16 v3, v19

    move-object/from16 v7, p2

    move/from16 v19, v2

    move-object v2, v9

    move v9, v6

    .end local v6    # "wireType":I
    .end local v14    # "number":I
    .end local v17    # "fieldOffset":J
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .restart local v3    # "position":I
    .restart local v4    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_d

    .line 4005
    move-object v6, v1

    invoke-direct {v0, v6, v12}, Lcom/google/protobuf/MessageSchema;->mutableMessageFieldForMerge(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    .line 4006
    .local v1, "current":Ljava/lang/Object;
    nop

    .line 4008
    move-object v14, v2

    .end local v2    # "unsafe":Lsun/misc/Unsafe;
    .local v14, "unsafe":Lsun/misc/Unsafe;
    invoke-direct {v0, v12}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v2

    .line 4007
    move/from16 v17, v10

    move v15, v11

    move-wide v10, v4

    move/from16 v5, p4

    move v4, v3

    move-object v3, v7

    move-object v7, v6

    move-object v6, v8

    .end local v3    # "position":I
    .end local v11    # "typeAndOffset":I
    .local v4, "position":I
    .local v10, "fieldOffset":J
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/ArrayDecoders;->mergeMessageField(Ljava/lang/Object;Lcom/google/protobuf/Schema;[BIILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 4009
    move-object v8, v3

    move-object v3, v1

    move-object v1, v6

    .end local v1    # "current":Ljava/lang/Object;
    .end local v4    # "position":I
    .local v2, "position":I
    .local v3, "current":Ljava/lang/Object;
    invoke-direct {v0, v7, v12, v3}, Lcom/google/protobuf/MessageSchema;->storeMessageField(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 4010
    or-int v4, v24, v22

    .line 4011
    .end local v24    # "currentPresenceField":I
    .local v4, "currentPresenceField":I
    move-object v3, v7

    move-object v7, v1

    move-object v1, v3

    move v3, v2

    move v10, v4

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    move/from16 v4, p4

    goto/16 :goto_0

    .line 4004
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .end local v15    # "typeAndOffset":I
    .end local v17    # "fieldType":I
    .local v2, "unsafe":Lsun/misc/Unsafe;
    .local v3, "position":I
    .local v4, "fieldOffset":J
    .local v10, "fieldType":I
    .restart local v11    # "typeAndOffset":I
    .restart local v24    # "currentPresenceField":I
    :cond_d
    move-object v14, v7

    move-object v7, v1

    move-object v1, v8

    move-object v8, v14

    move-object v14, v2

    move v2, v3

    move/from16 v17, v10

    move v15, v11

    move-wide v10, v4

    .end local v3    # "position":I
    .end local v4    # "fieldOffset":J
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v10, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .restart local v17    # "fieldType":I
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_8

    .line 3992
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_6
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v6, 0x2

    if-ne v9, v6, :cond_f

    .line 3993
    invoke-static {v15}, Lcom/google/protobuf/MessageSchema;->isEnforceUtf8(I)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 3994
    invoke-static {v8, v2, v1}, Lcom/google/protobuf/ArrayDecoders;->decodeStringRequireUtf8([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v3, v2

    goto :goto_6

    .line 3996
    :cond_e
    invoke-static {v8, v2, v1}, Lcom/google/protobuf/ArrayDecoders;->decodeString([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v3, v2

    .line 3998
    .end local v2    # "position":I
    .restart local v3    # "position":I
    :goto_6
    iget-object v2, v1, Lcom/google/protobuf/ArrayDecoders$Registers;->object1:Ljava/lang/Object;

    invoke-virtual {v14, v7, v10, v11, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 3999
    or-int v2, v24, v22

    .line 4000
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3992
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_f
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_8

    .line 3984
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_7
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_11

    .line 3985
    invoke-static {v8, v2, v1}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 3986
    .end local v2    # "position":I
    .restart local v3    # "position":I
    iget-wide v4, v1, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    const-wide/16 v26, 0x0

    cmp-long v2, v4, v26

    if-eqz v2, :cond_10

    const/4 v2, 0x1

    goto :goto_7

    :cond_10
    move/from16 v2, v23

    :goto_7
    invoke-static {v7, v10, v11, v2}, Lcom/google/protobuf/UnsafeUtil;->putBoolean(Ljava/lang/Object;JZ)V

    .line 3987
    or-int v2, v24, v22

    .line 3988
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3984
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_11
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_8

    .line 3976
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_8
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-ne v9, v3, :cond_12

    .line 3977
    invoke-static {v8, v2}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed32([BI)I

    move-result v3

    invoke-virtual {v14, v7, v10, v11, v3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3978
    add-int/lit8 v3, v2, 0x4

    .line 3979
    .end local v2    # "position":I
    .restart local v3    # "position":I
    or-int v2, v24, v22

    .line 3980
    .end local v24    # "currentPresenceField":I
    .local v2, "currentPresenceField":I
    move-object v4, v7

    move-object v7, v1

    move-object v1, v4

    move/from16 v4, p4

    move v10, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3976
    .end local v3    # "position":I
    .local v2, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_12
    move-object/from16 v28, v7

    move-object v7, v1

    move-wide/from16 v29, v10

    move v10, v2

    move-object/from16 v11, v28

    move-wide/from16 v1, v29

    goto/16 :goto_8

    .line 3967
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_9
    move-object v8, v7

    move-object v7, v1

    move-object v1, v8

    move/from16 v8, v19

    move/from16 v19, v2

    move v2, v8

    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move-wide/from16 v10, v28

    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .local v2, "position":I
    .local v9, "wireType":I
    .local v10, "fieldOffset":J
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v3, 0x1

    if-ne v9, v3, :cond_13

    .line 3968
    invoke-static {v8, v2}, Lcom/google/protobuf/ArrayDecoders;->decodeFixed64([BI)J

    move-result-wide v5

    move-wide v3, v10

    move v10, v2

    move-object v2, v7

    move-object v7, v1

    move-object v1, v14

    .end local v2    # "position":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v1, "unsafe":Lsun/misc/Unsafe;
    .local v3, "fieldOffset":J
    .local v10, "position":I
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 3969
    move-object v1, v2

    .end local v1    # "unsafe":Lsun/misc/Unsafe;
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    add-int/lit8 v2, v10, 0x8

    .line 3970
    .end local v10    # "position":I
    .restart local v2    # "position":I
    or-int v10, v24, v22

    .line 3971
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move v3, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3967
    .end local v3    # "fieldOffset":J
    .local v10, "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    :cond_13
    move-object v3, v7

    move-object v7, v1

    move-object v1, v3

    move-wide v3, v10

    move v10, v2

    .end local v2    # "position":I
    .restart local v3    # "fieldOffset":J
    .local v10, "position":I
    move-object v11, v1

    move-wide v1, v3

    goto/16 :goto_8

    .line 3958
    .end local v3    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_a
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-wide/from16 v3, v17

    move/from16 v17, p3

    move-object v14, v9

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v3    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_14

    .line 3959
    invoke-static {v8, v10, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint32([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    .line 3960
    .end local v10    # "position":I
    .local v2, "position":I
    iget v5, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->int1:I

    invoke-virtual {v14, v1, v3, v4, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 3961
    or-int v10, v24, v22

    .line 3962
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move v3, v2

    move-object v2, v8

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3958
    .end local v2    # "position":I
    .local v10, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_14
    move-object v11, v1

    move-wide v1, v3

    goto/16 :goto_8

    .line 3949
    .end local v3    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .local v2, "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_b
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-wide/from16 v3, v17

    move/from16 v17, p3

    move-object v14, v9

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move v9, v6

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v3    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-nez v9, :cond_15

    .line 3950
    invoke-static {v8, v10, v7}, Lcom/google/protobuf/ArrayDecoders;->decodeVarint64([BILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v10

    .line 3951
    iget-wide v5, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->long1:J

    move-object v2, v1

    move-object v1, v14

    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v1    # "unsafe":Lsun/misc/Unsafe;
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 3952
    move-object v11, v2

    move-wide v1, v3

    .end local v3    # "fieldOffset":J
    .local v1, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    or-int v3, v24, v22

    .line 3953
    .end local v24    # "currentPresenceField":I
    .local v3, "currentPresenceField":I
    move v1, v10

    move v10, v3

    move v3, v1

    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3949
    .end local v1    # "fieldOffset":J
    .local v3, "fieldOffset":J
    .restart local v24    # "currentPresenceField":I
    :cond_15
    move-object v11, v1

    move-wide v1, v3

    .end local v3    # "fieldOffset":J
    .restart local v1    # "fieldOffset":J
    goto/16 :goto_8

    .line 3940
    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .local p3, "fieldType":I
    :pswitch_c
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    if-ne v9, v3, :cond_16

    .line 3941
    invoke-static {v8, v10}, Lcom/google/protobuf/ArrayDecoders;->decodeFloat([BI)F

    move-result v3

    invoke-static {v11, v1, v2, v3}, Lcom/google/protobuf/UnsafeUtil;->putFloat(Ljava/lang/Object;JF)V

    .line 3942
    add-int/lit8 v3, v10, 0x4

    .line 3943
    .end local v10    # "position":I
    .local v3, "position":I
    or-int v10, v24, v22

    .line 3944
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 3932
    .end local v1    # "fieldOffset":J
    .end local v3    # "position":I
    .end local v15    # "typeAndOffset":I
    .end local v25    # "number":I
    .restart local v2    # "presenceFieldOffset":I
    .restart local v6    # "wireType":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceFieldOffset":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    .restart local v24    # "currentPresenceField":I
    .local p3, "fieldType":I
    :pswitch_d
    move-object/from16 v8, p2

    move v15, v11

    move/from16 v25, v14

    move-object v11, v1

    move-object v14, v9

    move v9, v6

    move-wide/from16 v28, v17

    move/from16 v17, p3

    move/from16 p3, v10

    move/from16 v10, v19

    move/from16 v19, v2

    move-wide/from16 v1, v28

    .end local v2    # "presenceFieldOffset":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .local v19, "presenceFieldOffset":I
    .restart local v25    # "number":I
    .local p3, "currentPresenceFieldOffset":I
    const/4 v3, 0x1

    if-ne v9, v3, :cond_16

    .line 3933
    invoke-static {v8, v10}, Lcom/google/protobuf/ArrayDecoders;->decodeDouble([BI)D

    move-result-wide v3

    invoke-static {v11, v1, v2, v3, v4}, Lcom/google/protobuf/UnsafeUtil;->putDouble(Ljava/lang/Object;JD)V

    .line 3934
    add-int/lit8 v3, v10, 0x8

    .line 3935
    .end local v10    # "position":I
    .restart local v3    # "position":I
    or-int v10, v24, v22

    .line 3936
    .end local v24    # "currentPresenceField":I
    .local v10, "currentPresenceField":I
    move/from16 v4, p4

    move-object v2, v8

    move-object v1, v11

    move v11, v12

    move v6, v13

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v8, p3

    goto/16 :goto_0

    .line 4081
    .end local v3    # "position":I
    .end local v19    # "presenceFieldOffset":I
    .end local v20    # "presenceMaskAndOffset":I
    .end local v22    # "presenceMask":I
    .local v10, "position":I
    .restart local v24    # "currentPresenceField":I
    :cond_16
    :goto_8
    move/from16 v8, p3

    move v11, v9

    move v2, v10

    move v5, v13

    move/from16 v10, v25

    move-object v9, v0

    move-object/from16 v25, v14

    goto/16 :goto_c

    .end local v1    # "fieldOffset":J
    .end local v15    # "typeAndOffset":I
    .end local v24    # "currentPresenceField":I
    .end local v25    # "number":I
    .end local p3    # "currentPresenceFieldOffset":I
    .local v5, "fieldType":I
    .restart local v6    # "wireType":I
    .restart local v8    # "currentPresenceFieldOffset":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceField":I
    .restart local v11    # "typeAndOffset":I
    .local v14, "number":I
    .local v17, "fieldOffset":J
    .local v19, "position":I
    :cond_17
    move/from16 v24, v10

    move v15, v11

    move/from16 v25, v14

    move/from16 v10, v19

    move-object v11, v1

    move-object v14, v9

    move-wide/from16 v1, v17

    move/from16 v17, v5

    move v9, v6

    .end local v5    # "fieldType":I
    .end local v6    # "wireType":I
    .end local v11    # "typeAndOffset":I
    .end local v19    # "position":I
    .restart local v1    # "fieldOffset":J
    .local v9, "wireType":I
    .local v10, "position":I
    .local v14, "unsafe":Lsun/misc/Unsafe;
    .restart local v15    # "typeAndOffset":I
    .local v17, "fieldType":I
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "number":I
    const/16 v3, 0x1b

    move/from16 v4, v17

    .end local v17    # "fieldType":I
    .local v4, "fieldType":I
    if-ne v4, v3, :cond_1b

    .line 4083
    const/4 v6, 0x2

    if-ne v9, v6, :cond_1a

    .line 4084
    invoke-virtual {v14, v11, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/Internal$ProtobufList;

    .line 4085
    .local v3, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    invoke-interface {v3}, Lcom/google/protobuf/Internal$ProtobufList;->isModifiable()Z

    move-result v5

    if-nez v5, :cond_19

    .line 4086
    invoke-interface {v3}, Lcom/google/protobuf/Internal$ProtobufList;->size()I

    move-result v5

    .line 4087
    .local v5, "size":I
    nop

    .line 4089
    if-nez v5, :cond_18

    const/16 v6, 0xa

    goto :goto_9

    :cond_18
    mul-int/lit8 v6, v5, 0x2

    .line 4088
    :goto_9
    invoke-interface {v3, v6}, Lcom/google/protobuf/Internal$ProtobufList;->mutableCopyWithCapacity(I)Lcom/google/protobuf/Internal$ProtobufList;

    move-result-object v3

    .line 4090
    invoke-virtual {v14, v11, v1, v2, v3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v6, v3

    goto :goto_a

    .line 4085
    .end local v5    # "size":I
    :cond_19
    move-object v6, v3

    .line 4092
    .end local v3    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .local v6, "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    :goto_a
    nop

    .line 4094
    move-wide v2, v1

    .end local v1    # "fieldOffset":J
    .local v2, "fieldOffset":J
    invoke-direct {v0, v12}, Lcom/google/protobuf/MessageSchema;->getMessageFieldSchema(I)Lcom/google/protobuf/Schema;

    move-result-object v1

    .line 4093
    move v5, v10

    move v10, v4

    move v4, v5

    move/from16 v5, p4

    move/from16 v17, v8

    move v8, v12

    move-wide/from16 v28, v2

    move-object/from16 v3, p2

    move v2, v13

    move-wide/from16 v12, v28

    .end local v13    # "tag":I
    .local v2, "tag":I
    .local v4, "position":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .local v17, "currentPresenceFieldOffset":I
    invoke-static/range {v1 .. v7}, Lcom/google/protobuf/ArrayDecoders;->decodeMessageList(Lcom/google/protobuf/Schema;I[BIILcom/google/protobuf/Internal$ProtobufList;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v1

    .line 4095
    move v5, v2

    .end local v2    # "tag":I
    .end local v4    # "position":I
    .local v1, "position":I
    .local v5, "tag":I
    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v3, v1

    move v6, v5

    move-object v1, v11

    move-object v9, v14

    move/from16 v5, v16

    move/from16 v10, v24

    move v11, v8

    move/from16 v8, v17

    goto/16 :goto_0

    .line 4083
    .end local v5    # "tag":I
    .end local v6    # "list":Lcom/google/protobuf/Internal$ProtobufList;, "Lcom/google/protobuf/Internal$ProtobufList<*>;"
    .end local v17    # "currentPresenceFieldOffset":I
    .local v1, "fieldOffset":J
    .local v4, "fieldType":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "position":I
    .local v12, "pos":I
    .restart local v13    # "tag":I
    :cond_1a
    move/from16 v17, v8

    move v3, v10

    move v8, v12

    move v5, v13

    move-wide v12, v1

    move v10, v4

    .end local v1    # "fieldOffset":J
    .end local v4    # "fieldType":I
    .end local v13    # "tag":I
    .local v3, "position":I
    .restart local v5    # "tag":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v17    # "currentPresenceFieldOffset":I
    move v11, v9

    move/from16 v10, v25

    move v9, v5

    move-object/from16 v25, v14

    goto/16 :goto_b

    .line 4097
    .end local v3    # "position":I
    .end local v5    # "tag":I
    .end local v17    # "currentPresenceFieldOffset":I
    .restart local v1    # "fieldOffset":J
    .restart local v4    # "fieldType":I
    .local v8, "currentPresenceFieldOffset":I
    .local v10, "position":I
    .local v12, "pos":I
    .restart local v13    # "tag":I
    :cond_1b
    move/from16 v17, v8

    move v3, v10

    move v8, v12

    move v5, v13

    move-wide v12, v1

    move v10, v4

    .end local v1    # "fieldOffset":J
    .end local v4    # "fieldType":I
    .end local v13    # "tag":I
    .restart local v3    # "position":I
    .restart local v5    # "tag":I
    .local v8, "pos":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v17    # "currentPresenceFieldOffset":I
    const/16 v1, 0x31

    if-gt v10, v1, :cond_1d

    .line 4099
    move v1, v3

    .line 4100
    .local v1, "oldPosition":I
    move v7, v9

    move v4, v10

    .end local v9    # "wireType":I
    .end local v10    # "fieldType":I
    .restart local v4    # "fieldType":I
    .local v7, "wireType":I
    int-to-long v9, v15

    .line 4101
    move-object/from16 v2, p2

    move/from16 v18, v15

    move/from16 v6, v25

    move v15, v1

    move-object v1, v11

    move-object/from16 v25, v14

    move-object/from16 v14, p6

    move v11, v4

    move/from16 v4, p4

    .end local v1    # "oldPosition":I
    .end local v4    # "fieldType":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v6, "number":I
    .local v11, "fieldType":I
    .local v15, "oldPosition":I
    .local v18, "typeAndOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    invoke-direct/range {v0 .. v14}, Lcom/google/protobuf/MessageSchema;->parseRepeatedField(Ljava/lang/Object;[BIIIIIIJIJLcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4114
    move v9, v5

    move v10, v6

    move-wide v1, v12

    move v12, v11

    move v11, v7

    .end local v5    # "tag":I
    .end local v6    # "number":I
    .end local v7    # "wireType":I
    .local v1, "fieldOffset":J
    .local v9, "tag":I
    .local v10, "number":I
    .local v11, "wireType":I
    .local v12, "fieldType":I
    if-eq v3, v15, :cond_1c

    .line 4115
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v11, v8

    move v6, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_0

    .line 4117
    .end local v15    # "oldPosition":I
    :cond_1c
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    goto/16 :goto_c

    .end local v1    # "fieldOffset":J
    .end local v11    # "wireType":I
    .end local v18    # "typeAndOffset":I
    .restart local v5    # "tag":I
    .local v9, "wireType":I
    .local v10, "fieldType":I
    .local v12, "fieldOffset":J
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v15, "typeAndOffset":I
    .local v25, "number":I
    :cond_1d
    move v11, v9

    move-wide v1, v12

    move/from16 v18, v15

    move v9, v5

    move v12, v10

    move/from16 v10, v25

    move-object/from16 v25, v14

    .end local v5    # "tag":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .end local v15    # "typeAndOffset":I
    .restart local v1    # "fieldOffset":J
    .local v9, "tag":I
    .local v10, "number":I
    .restart local v11    # "wireType":I
    .local v12, "fieldType":I
    .restart local v18    # "typeAndOffset":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    const/16 v0, 0x32

    if-ne v12, v0, :cond_20

    .line 4118
    const/4 v6, 0x2

    if-ne v11, v6, :cond_1f

    .line 4119
    move v13, v3

    .line 4120
    .local v13, "oldPosition":I
    move-object/from16 v0, p0

    move/from16 v4, p4

    move-wide v6, v1

    move v5, v8

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v8, p6

    .end local v1    # "fieldOffset":J
    .end local v8    # "pos":I
    .local v5, "pos":I
    .local v6, "fieldOffset":J
    invoke-direct/range {v0 .. v8}, Lcom/google/protobuf/MessageSchema;->parseMapField(Ljava/lang/Object;[BIIIJLcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4121
    move v8, v5

    move-wide v1, v6

    .end local v5    # "pos":I
    .end local v6    # "fieldOffset":J
    .restart local v1    # "fieldOffset":J
    .restart local v8    # "pos":I
    if-eq v3, v13, :cond_1e

    .line 4122
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v7, p6

    move v11, v8

    move v6, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_0

    .line 4124
    .end local v13    # "oldPosition":I
    :cond_1e
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    goto/16 :goto_c

    .line 4146
    .end local v1    # "fieldOffset":J
    .end local v10    # "number":I
    .end local v11    # "wireType":I
    .end local v12    # "fieldType":I
    .end local v18    # "typeAndOffset":I
    .local v5, "tag":I
    .local v9, "wireType":I
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v25, "number":I
    :cond_1f
    :goto_b
    move-object/from16 v7, p6

    move v2, v3

    move v12, v8

    move v5, v9

    move/from16 v8, v17

    move-object/from16 v9, p0

    .end local v5    # "tag":I
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .local v9, "tag":I
    .restart local v10    # "number":I
    .restart local v11    # "wireType":I
    .local v25, "unsafe":Lsun/misc/Unsafe;
    goto :goto_c

    .line 4126
    .restart local v1    # "fieldOffset":J
    .restart local v12    # "fieldType":I
    .restart local v18    # "typeAndOffset":I
    :cond_20
    move v14, v3

    .line 4127
    .local v14, "oldPosition":I
    nop

    .line 4128
    move-object/from16 v0, p0

    move/from16 v4, p4

    move-object/from16 v13, p6

    move v5, v9

    move v6, v10

    move v7, v11

    move v9, v12

    move-wide v10, v1

    move v12, v8

    move/from16 v8, v18

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .end local v1    # "fieldOffset":J
    .end local v11    # "wireType":I
    .end local v18    # "typeAndOffset":I
    .restart local v5    # "tag":I
    .local v6, "number":I
    .restart local v7    # "wireType":I
    .local v8, "typeAndOffset":I
    .local v9, "fieldType":I
    .local v10, "fieldOffset":J
    .local v12, "pos":I
    invoke-direct/range {v0 .. v13}, Lcom/google/protobuf/MessageSchema;->parseOneofField(Ljava/lang/Object;[BIIIIIIIJILcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v3

    .line 4141
    move v15, v8

    move v4, v9

    move-wide v1, v10

    move v8, v12

    move-object v9, v0

    move v10, v6

    move v11, v7

    move-object v7, v13

    .end local v6    # "number":I
    .end local v7    # "wireType":I
    .end local v9    # "fieldType":I
    .end local v12    # "pos":I
    .restart local v1    # "fieldOffset":J
    .restart local v4    # "fieldType":I
    .local v8, "pos":I
    .local v10, "number":I
    .restart local v11    # "wireType":I
    .restart local v15    # "typeAndOffset":I
    if-eq v3, v14, :cond_21

    .line 4142
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v4, p4

    move v6, v5

    move v11, v8

    move-object v0, v9

    move/from16 v5, v16

    move/from16 v8, v17

    move/from16 v10, v24

    move-object/from16 v9, v25

    goto/16 :goto_0

    .line 4141
    :cond_21
    move v2, v3

    move v12, v8

    move/from16 v8, v17

    .line 4146
    .end local v1    # "fieldOffset":J
    .end local v3    # "position":I
    .end local v4    # "fieldType":I
    .end local v14    # "oldPosition":I
    .end local v15    # "typeAndOffset":I
    .end local v17    # "currentPresenceFieldOffset":I
    .local v2, "position":I
    .local v8, "currentPresenceFieldOffset":I
    .restart local v12    # "pos":I
    :goto_c
    move/from16 v15, p5

    if-ne v5, v15, :cond_22

    if-eqz v15, :cond_22

    .line 4147
    move-object/from16 v7, p1

    move/from16 v13, p4

    move v6, v2

    move v10, v8

    move v8, v5

    move/from16 v11, v24

    goto/16 :goto_f

    .line 4150
    :cond_22
    iget-boolean v0, v9, Lcom/google/protobuf/MessageSchema;->hasExtensions:Z

    if-eqz v0, :cond_24

    iget-object v0, v7, Lcom/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    .line 4151
    invoke-static {}, Lcom/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/google/protobuf/ExtensionRegistryLite;

    move-result-object v1

    if-eq v0, v1, :cond_23

    .line 4152
    move v0, v5

    .end local v5    # "tag":I
    .local v0, "tag":I
    iget-object v5, v9, Lcom/google/protobuf/MessageSchema;->defaultInstance:Lcom/google/protobuf/MessageLite;

    iget-object v6, v9, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    .line 4153
    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move/from16 v3, p4

    invoke-static/range {v0 .. v7}, Lcom/google/protobuf/ArrayDecoders;->decodeExtensionOrUnknownField(I[BIILjava/lang/Object;Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/UnknownFieldSchema;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move-object v7, v4

    move/from16 v13, p4

    move v5, v0

    move v3, v2

    .end local v0    # "tag":I
    .restart local v5    # "tag":I
    goto :goto_e

    .line 4151
    :cond_23
    move-object/from16 v7, p1

    goto :goto_d

    .line 4150
    :cond_24
    move-object/from16 v7, p1

    .line 4163
    :goto_d
    nop

    .line 4165
    invoke-static {v7}, Lcom/google/protobuf/MessageSchema;->getMutableUnknownFields(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v4

    .line 4164
    move-object/from16 v1, p2

    move/from16 v3, p4

    move v0, v5

    move-object/from16 v5, p6

    .end local v5    # "tag":I
    .restart local v0    # "tag":I
    invoke-static/range {v0 .. v5}, Lcom/google/protobuf/ArrayDecoders;->decodeUnknownField(I[BIILcom/google/protobuf/UnknownFieldSetLite;Lcom/google/protobuf/ArrayDecoders$Registers;)I

    move-result v2

    move v13, v3

    move v5, v0

    move v3, v2

    .line 4167
    .end local v0    # "tag":I
    .end local v2    # "position":I
    .end local v10    # "number":I
    .end local v11    # "wireType":I
    .restart local v3    # "position":I
    .restart local v5    # "tag":I
    :goto_e
    move-object/from16 v2, p2

    move v6, v5

    move-object v1, v7

    move-object v0, v9

    move v11, v12

    move v4, v13

    move/from16 v5, v16

    move/from16 v10, v24

    move-object/from16 v9, v25

    move-object/from16 v7, p6

    goto/16 :goto_0

    .line 3890
    .end local v12    # "pos":I
    .end local v16    # "oldNumber":I
    .end local v24    # "currentPresenceField":I
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v5, "oldNumber":I
    .local v6, "tag":I
    .local v9, "unsafe":Lsun/misc/Unsafe;
    .local v10, "currentPresenceField":I
    .local v11, "pos":I
    :cond_25
    move/from16 v15, p5

    move-object v7, v1

    move v13, v4

    move/from16 v17, v8

    move-object/from16 v25, v9

    move/from16 v24, v10

    move-object v9, v0

    .end local v8    # "currentPresenceFieldOffset":I
    .end local v9    # "unsafe":Lsun/misc/Unsafe;
    .end local v10    # "currentPresenceField":I
    .restart local v17    # "currentPresenceFieldOffset":I
    .restart local v24    # "currentPresenceField":I
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    move/from16 v16, v5

    move v8, v6

    move v12, v11

    move/from16 v10, v17

    move v6, v3

    move/from16 v11, v24

    .line 4168
    .end local v3    # "position":I
    .end local v5    # "oldNumber":I
    .end local v17    # "currentPresenceFieldOffset":I
    .end local v24    # "currentPresenceField":I
    .local v6, "position":I
    .local v8, "tag":I
    .local v10, "currentPresenceFieldOffset":I
    .local v11, "currentPresenceField":I
    .restart local v12    # "pos":I
    .restart local v16    # "oldNumber":I
    :goto_f
    const v3, 0xfffff

    if-eq v10, v3, :cond_26

    .line 4169
    int-to-long v0, v10

    move-object/from16 v14, v25

    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .local v14, "unsafe":Lsun/misc/Unsafe;
    invoke-virtual {v14, v7, v0, v1, v11}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_10

    .line 4168
    .end local v14    # "unsafe":Lsun/misc/Unsafe;
    .restart local v25    # "unsafe":Lsun/misc/Unsafe;
    :cond_26
    move-object/from16 v14, v25

    .line 4171
    .end local v25    # "unsafe":Lsun/misc/Unsafe;
    .restart local v14    # "unsafe":Lsun/misc/Unsafe;
    :goto_10
    const/4 v0, 0x0

    .line 4172
    .local v0, "unknownFields":Lcom/google/protobuf/UnknownFieldSetLite;
    iget v1, v9, Lcom/google/protobuf/MessageSchema;->checkInitializedCount:I

    move-object v3, v0

    move v0, v1

    .local v0, "i":I
    .local v3, "unknownFields":Lcom/google/protobuf/UnknownFieldSetLite;
    :goto_11
    iget v1, v9, Lcom/google/protobuf/MessageSchema;->oneofFieldPositionsStart:I

    if-ge v0, v1, :cond_27

    .line 4173
    iget-object v1, v9, Lcom/google/protobuf/MessageSchema;->intArray:[I

    aget v2, v1, v0

    iget-object v4, v9, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    .line 4174
    move-object/from16 v5, p1

    move-object v1, v7

    move v7, v0

    move-object v0, v9

    .end local v0    # "i":I
    .local v7, "i":I
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/MessageSchema;->filterMapUnknownEnumValues(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/protobuf/UnknownFieldSetLite;

    .line 4172
    add-int/lit8 v2, v7, 0x1

    move-object v7, v1

    move v0, v2

    .end local v7    # "i":I
    .local v2, "i":I
    goto :goto_11

    .end local v2    # "i":I
    .restart local v0    # "i":I
    :cond_27
    move-object v1, v7

    move v7, v0

    move-object v0, v9

    .line 4181
    .end local v0    # "i":I
    if-eqz v3, :cond_28

    .line 4182
    iget-object v2, v0, Lcom/google/protobuf/MessageSchema;->unknownFieldSchema:Lcom/google/protobuf/UnknownFieldSchema;

    .line 4183
    invoke-virtual {v2, v1, v3}, Lcom/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 4185
    :cond_28
    if-nez v15, :cond_2a

    .line 4186
    if-ne v6, v13, :cond_29

    goto :goto_12

    .line 4187
    :cond_29
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 4190
    :cond_2a
    if-gt v6, v13, :cond_2b

    if-ne v8, v15, :cond_2b

    .line 4194
    :goto_12
    return v6

    .line 4191
    :cond_2b
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_a
        :pswitch_3
        :pswitch_8
        :pswitch_9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public writeTo(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .locals 2
    .param p2, "writer"    # Lcom/google/protobuf/Writer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "message",
            "writer"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2024
    .local p0, "this":Lcom/google/protobuf/MessageSchema;, "Lcom/google/protobuf/MessageSchema<TT;>;"
    .local p1, "message":Ljava/lang/Object;, "TT;"
    invoke-interface {p2}, Lcom/google/protobuf/Writer;->fieldOrder()Lcom/google/protobuf/Writer$FieldOrder;

    move-result-object v0

    sget-object v1, Lcom/google/protobuf/Writer$FieldOrder;->DESCENDING:Lcom/google/protobuf/Writer$FieldOrder;

    if-ne v0, v1, :cond_0

    .line 2025
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->writeFieldsInDescendingOrder(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    goto :goto_0

    .line 2027
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/google/protobuf/MessageSchema;->writeFieldsInAscendingOrder(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    .line 2029
    :goto_0
    return-void
.end method
