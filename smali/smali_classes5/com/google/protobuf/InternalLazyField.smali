.class Lcom/google/protobuf/InternalLazyField;
.super Ljava/lang/Object;
.source "InternalLazyField.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/protobuf/InternalLazyField$LazyIterator;,
        Lcom/google/protobuf/InternalLazyField$LazyEntry;
    }
.end annotation


# instance fields
.field private volatile bytes:Lcom/google/protobuf/ByteString;

.field private volatile corrupted:Z

.field private final defaultInstance:Lcom/google/protobuf/MessageLite;

.field private final extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

.field protected volatile value:Lcom/google/protobuf/MessageLite;


# direct methods
.method constructor <init>(Lcom/google/protobuf/MessageLite;)V
    .locals 2
    .param p1, "message"    # Lcom/google/protobuf/MessageLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    if-eqz p1, :cond_0

    .line 70
    iput-object p1, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    .line 71
    invoke-interface {p1}, Lcom/google/protobuf/MessageLite;->getDefaultInstanceForType()Lcom/google/protobuf/MessageLite;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    .line 72
    invoke-static {}, Lcom/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Lcom/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    .line 74
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/protobuf/InternalLazyField;->corrupted:Z

    .line 75
    return-void

    .line 68
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "message cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor <init>(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/ByteString;)V
    .locals 2
    .param p1, "defaultInstance"    # Lcom/google/protobuf/MessageLite;
    .param p2, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .param p3, "bytes"    # Lcom/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "defaultInstance",
            "extensionRegistry",
            "bytes"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    if-eqz p1, :cond_2

    .line 50
    if-eqz p2, :cond_1

    .line 53
    if-eqz p3, :cond_0

    .line 56
    iput-object p1, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    .line 57
    iput-object p2, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    .line 58
    iput-object p3, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/protobuf/InternalLazyField;->corrupted:Z

    .line 60
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    .line 61
    return-void

    .line 54
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bytes cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "extensionRegistry cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "defaultInstance cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private ensureInitialized()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    if-eqz v0, :cond_0

    .line 206
    return-void

    .line 209
    :cond_0
    monitor-enter p0

    .line 210
    :try_start_0
    iget-boolean v0, p0, Lcom/google/protobuf/InternalLazyField;->corrupted:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 215
    :try_start_1
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    invoke-interface {v0}, Lcom/google/protobuf/MessageLite;->getParserForType()Lcom/google/protobuf/Parser;

    move-result-object v0

    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    iget-object v2, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    invoke-interface {v0, v1, v2}, Lcom/google/protobuf/Parser;->parseFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/protobuf/MessageLite;

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;
    :try_end_1
    .catch Lcom/google/protobuf/InvalidProtocolBufferException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 219
    nop

    .line 220
    :try_start_2
    monitor-exit p0

    .line 221
    return-void

    .line 216
    :catch_0
    move-exception v0

    .line 217
    .local v0, "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/protobuf/InternalLazyField;->corrupted:Z

    .line 218
    throw v0

    .line 211
    .end local v0    # "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    :cond_1
    new-instance v0, Lcom/google/protobuf/InvalidProtocolBufferException;

    const-string v1, "Repeat access to corrupted lazy field"

    invoke-direct {v0, v1}, Lcom/google/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 220
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method private hasBytes()Z
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isEmpty()Z
    .locals 2

    .line 196
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->isEmpty()Z

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    return v0
.end method

.method static mergeFrom(Lcom/google/protobuf/InternalLazyField;Lcom/google/protobuf/CodedInputStream;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/InternalLazyField;
    .locals 4
    .param p0, "lazyField"    # Lcom/google/protobuf/InternalLazyField;
    .param p1, "input"    # Lcom/google/protobuf/CodedInputStream;
    .param p2, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "lazyField",
            "input",
            "extensionRegistry"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-virtual {p1}, Lcom/google/protobuf/CodedInputStream;->readBytes()Lcom/google/protobuf/ByteString;

    move-result-object v0

    .line 92
    .local v0, "inputBytes":Lcom/google/protobuf/ByteString;
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 93
    new-instance v1, Lcom/google/protobuf/InternalLazyField;

    iget-object v2, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    invoke-direct {v1, v2, p2, v0}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/ByteString;)V

    return-object v1

    .line 96
    :cond_0
    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 97
    return-object p0

    .line 100
    :cond_1
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->hasBytes()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 101
    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    if-ne v1, p2, :cond_2

    .line 102
    new-instance v1, Lcom/google/protobuf/InternalLazyField;

    iget-object v2, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    iget-object v3, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    .line 103
    invoke-virtual {v3, v0}, Lcom/google/protobuf/ByteString;->concat(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/ByteString;

    move-result-object v3

    invoke-direct {v1, v2, p2, v3}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/ByteString;)V

    .line 102
    return-object v1

    .line 108
    :cond_2
    :try_start_0
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->ensureInitialized()V
    :try_end_0
    .catch Lcom/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    goto :goto_0

    .line 109
    :catch_0
    move-exception v1

    .line 110
    .local v1, "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    new-instance v2, Lcom/google/protobuf/InvalidProtobufRuntimeException;

    const-string v3, "Cannot merge invalid lazy field from bytes that is absent or with a different extension registry."

    invoke-direct {v2, v3, v1}, Lcom/google/protobuf/InvalidProtobufRuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v2

    .line 118
    .end local v1    # "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    :cond_3
    :goto_0
    invoke-static {p0, v0, p2}, Lcom/google/protobuf/InternalLazyField;->mergeValueFromBytes(Lcom/google/protobuf/InternalLazyField;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/InternalLazyField;

    move-result-object v1

    return-object v1
.end method

.method static mergeFrom(Lcom/google/protobuf/InternalLazyField;Lcom/google/protobuf/InternalLazyField;)Lcom/google/protobuf/InternalLazyField;
    .locals 5
    .param p0, "self"    # Lcom/google/protobuf/InternalLazyField;
    .param p1, "other"    # Lcom/google/protobuf/InternalLazyField;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "self",
            "other"
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    iget-object v1, p1, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    if-ne v0, v1, :cond_4

    .line 134
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    return-object p1

    .line 137
    :cond_0
    invoke-direct {p1}, Lcom/google/protobuf/InternalLazyField;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    return-object p0

    .line 143
    :cond_1
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->hasBytes()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p1}, Lcom/google/protobuf/InternalLazyField;->hasBytes()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    iget-object v1, p1, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    if-ne v0, v1, :cond_2

    .line 144
    new-instance v0, Lcom/google/protobuf/InternalLazyField;

    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    iget-object v2, p0, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    iget-object v3, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    iget-object v4, p1, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    .line 145
    invoke-virtual {v3, v4}, Lcom/google/protobuf/ByteString;->concat(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/ByteString;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/ByteString;)V

    .line 144
    return-object v0

    .line 151
    :cond_2
    :try_start_0
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->ensureInitialized()V
    :try_end_0
    .catch Lcom/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_0} :catch_0

    .line 160
    nop

    .line 163
    iget-object v0, p1, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    if-eqz v0, :cond_3

    .line 164
    new-instance v0, Lcom/google/protobuf/InternalLazyField;

    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    invoke-interface {v1}, Lcom/google/protobuf/MessageLite;->toBuilder()Lcom/google/protobuf/MessageLite$Builder;

    move-result-object v1

    iget-object v2, p1, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    invoke-interface {v1, v2}, Lcom/google/protobuf/MessageLite$Builder;->mergeFrom(Lcom/google/protobuf/MessageLite;)Lcom/google/protobuf/MessageLite$Builder;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/protobuf/MessageLite$Builder;->build()Lcom/google/protobuf/MessageLite;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;)V

    return-object v0

    .line 168
    :cond_3
    iget-object v0, p1, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    iget-object v1, p1, Lcom/google/protobuf/InternalLazyField;->extensionRegistry:Lcom/google/protobuf/ExtensionRegistryLite;

    invoke-static {p0, v0, v1}, Lcom/google/protobuf/InternalLazyField;->mergeValueFromBytes(Lcom/google/protobuf/InternalLazyField;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/InternalLazyField;

    move-result-object v0

    return-object v0

    .line 152
    :catch_0
    move-exception v0

    .line 156
    .local v0, "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    new-instance v1, Lcom/google/protobuf/InvalidProtobufRuntimeException;

    const-string v2, "Cannot merge invalid lazy field from bytes that is absent or with a different extension registry."

    invoke-direct {v1, v2, v0}, Lcom/google/protobuf/InvalidProtobufRuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    .line 129
    .end local v0    # "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "LazyFields with different default instances cannot be merged."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static mergeValueFromBytes(Lcom/google/protobuf/InternalLazyField;Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/InternalLazyField;
    .locals 3
    .param p0, "self"    # Lcom/google/protobuf/InternalLazyField;
    .param p1, "inputBytes"    # Lcom/google/protobuf/ByteString;
    .param p2, "extensionRegistry"    # Lcom/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "self",
            "inputBytes",
            "extensionRegistry"
        }
    .end annotation

    .line 179
    :try_start_0
    new-instance v0, Lcom/google/protobuf/InternalLazyField;

    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    .line 180
    invoke-interface {v1}, Lcom/google/protobuf/MessageLite;->toBuilder()Lcom/google/protobuf/MessageLite$Builder;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Lcom/google/protobuf/MessageLite$Builder;->mergeFrom(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ExtensionRegistryLite;)Lcom/google/protobuf/MessageLite$Builder;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/protobuf/MessageLite$Builder;->build()Lcom/google/protobuf/MessageLite;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/protobuf/InternalLazyField;-><init>(Lcom/google/protobuf/MessageLite;)V
    :try_end_0
    .catch Lcom/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    return-object v0

    .line 181
    :catch_0
    move-exception v0

    .line 185
    .local v0, "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    new-instance v1, Lcom/google/protobuf/InvalidProtobufRuntimeException;

    const-string v2, "Cannot merge lazy field from invalid bytes with a different extension registry."

    invoke-direct {v1, v2, v0}, Lcom/google/protobuf/InvalidProtobufRuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1
.end method


# virtual methods
.method computeMessageSetExtensionSize(I)I
    .locals 2
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "fieldNumber"
        }
    .end annotation

    .line 273
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 274
    invoke-static {v1, p1}, Lcom/google/protobuf/CodedOutputStream;->computeUInt32Size(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 275
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/google/protobuf/InternalLazyField;->computeSize(I)I

    move-result v1

    add-int/2addr v0, v1

    .line 273
    return v0
.end method

.method computeSize(I)I
    .locals 2
    .param p1, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "fieldNumber"
        }
    .end annotation

    .line 269
    invoke-static {p1}, Lcom/google/protobuf/CodedOutputStream;->computeTagSize(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/google/protobuf/InternalLazyField;->computeSizeNoTag()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method computeSizeNoTag()I
    .locals 1

    .line 265
    invoke-virtual {p0}, Lcom/google/protobuf/InternalLazyField;->getSerializedSize()I

    move-result v0

    invoke-static {v0}, Lcom/google/protobuf/CodedOutputStream;->computeLengthDelimitedFieldSize(I)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "obj"
        }
    .end annotation

    .line 294
    invoke-virtual {p0}, Lcom/google/protobuf/InternalLazyField;->getValue()Lcom/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method getSerializedSize()I
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    invoke-interface {v0}, Lcom/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    :goto_0
    return v0
.end method

.method getValue()Lcom/google/protobuf/MessageLite;
    .locals 2

    .line 232
    :try_start_0
    invoke-direct {p0}, Lcom/google/protobuf/InternalLazyField;->ensureInitialized()V

    .line 233
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;
    :try_end_0
    .catch Lcom/google/protobuf/InvalidProtocolBufferException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 234
    :catch_0
    move-exception v0

    .line 235
    .local v0, "e":Lcom/google/protobuf/InvalidProtocolBufferException;
    invoke-static {}, Lcom/google/protobuf/ExtensionRegistryLite;->lazyExtensionEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 240
    iget-object v1, p0, Lcom/google/protobuf/InternalLazyField;->defaultInstance:Lcom/google/protobuf/MessageLite;

    return-object v1

    .line 237
    :cond_0
    new-instance v1, Lcom/google/protobuf/InvalidProtobufRuntimeException;

    invoke-direct {v1, v0}, Lcom/google/protobuf/InvalidProtobufRuntimeException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public hashCode()I
    .locals 1

    .line 288
    invoke-virtual {p0}, Lcom/google/protobuf/InternalLazyField;->getValue()Lcom/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method toByteString()Lcom/google/protobuf/ByteString;
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    return-object v0

    .line 255
    :cond_0
    monitor-enter p0

    .line 256
    :try_start_0
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_1

    .line 257
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    monitor-exit p0

    return-object v0

    .line 259
    :cond_1
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    invoke-interface {v0}, Lcom/google/protobuf/MessageLite;->toByteString()Lcom/google/protobuf/ByteString;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    .line 260
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    monitor-exit p0

    return-object v0

    .line 261
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 300
    invoke-virtual {p0}, Lcom/google/protobuf/InternalLazyField;->getValue()Lcom/google/protobuf/MessageLite;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method writeTo(Lcom/google/protobuf/Writer;I)V
    .locals 1
    .param p1, "writer"    # Lcom/google/protobuf/Writer;
    .param p2, "fieldNumber"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "writer",
            "fieldNumber"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    if-eqz v0, :cond_0

    .line 280
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->bytes:Lcom/google/protobuf/ByteString;

    invoke-interface {p1, p2, v0}, Lcom/google/protobuf/Writer;->writeBytes(ILcom/google/protobuf/ByteString;)V

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/google/protobuf/InternalLazyField;->value:Lcom/google/protobuf/MessageLite;

    invoke-interface {p1, p2, v0}, Lcom/google/protobuf/Writer;->writeMessage(ILjava/lang/Object;)V

    .line 284
    :goto_0
    return-void
.end method
