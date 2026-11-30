.class final Lcom/google/protobuf/CodedInputStream$ArrayDecoderNewVarintTagsLengthsOnly;
.super Lcom/google/protobuf/CodedInputStream$ArrayDecoder;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ArrayDecoderNewVarintTagsLengthsOnly"
.end annotation


# direct methods
.method private constructor <init>([BIIZ)V
    .locals 6
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I
    .param p4, "immutable"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x0
        }
        names = {
            "buffer",
            "offset",
            "len",
            "immutable"
        }
    .end annotation

    .line 781
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .end local p1    # "buffer":[B
    .end local p2    # "offset":I
    .end local p3    # "len":I
    .end local p4    # "immutable":Z
    .local v1, "buffer":[B
    .local v2, "offset":I
    .local v3, "len":I
    .local v4, "immutable":Z
    invoke-direct/range {v0 .. v5}, Lcom/google/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZLcom/google/protobuf/CodedInputStream$1;)V

    .line 782
    return-void
.end method

.method synthetic constructor <init>([BIIZLcom/google/protobuf/CodedInputStream$1;)V
    .locals 0
    .param p1, "x0"    # [B
    .param p2, "x1"    # I
    .param p3, "x2"    # I
    .param p4, "x3"    # Z
    .param p5, "x4"    # Lcom/google/protobuf/CodedInputStream$1;

    .line 778
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/protobuf/CodedInputStream$ArrayDecoderNewVarintTagsLengthsOnly;-><init>([BIIZ)V

    return-void
.end method


# virtual methods
.method protected readRawVarint32Expected10BytesMax()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 791
    invoke-super {p0}, Lcom/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32Old()I

    move-result v0

    return v0
.end method

.method protected readRawVarint32Expected5BytesMax()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 786
    invoke-super {p0}, Lcom/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32New()I

    move-result v0

    return v0
.end method
