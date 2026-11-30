.class final Lcom/google/protobuf/Utf8$UnsafeProcessor;
.super Lcom/google/protobuf/Utf8$Processor;
.source "Utf8.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/protobuf/Utf8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UnsafeProcessor"
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 835
    invoke-direct {p0}, Lcom/google/protobuf/Utf8$Processor;-><init>()V

    return-void
.end method

.method static isAvailable()Z
    .locals 1

    .line 838
    invoke-static {}, Lcom/google/protobuf/UnsafeUtil;->hasUnsafeArrayOperations()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/google/protobuf/UnsafeUtil;->hasUnsafeByteBufferOperations()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 841
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 839
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private static unsafeEstimateConsecutiveAscii(JI)I
    .locals 6
    .param p0, "address"    # J
    .param p2, "maxChars"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10
        }
        names = {
            "address",
            "maxChars"
        }
    .end annotation

    .line 1182
    move v0, p2

    .line 1183
    .local v0, "remaining":I
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    .line 1185
    const/4 v1, 0x0

    return v1

    .line 1191
    :cond_0
    neg-long v1, p0

    const-wide/16 v3, 0x7

    and-long/2addr v1, v3

    long-to-int v1, v1

    .line 1192
    .local v1, "unaligned":I
    move v2, v1

    .local v2, "j":I
    :goto_0
    if-lez v2, :cond_2

    .line 1193
    const-wide/16 v3, 0x1

    add-long/2addr v3, p0

    .end local p0    # "address":J
    .local v3, "address":J
    invoke-static {p0, p1}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result p0

    if-gez p0, :cond_1

    .line 1194
    sub-int p0, v1, v2

    return p0

    .line 1192
    :cond_1
    add-int/lit8 v2, v2, -0x1

    move-wide p0, v3

    goto :goto_0

    .line 1201
    .end local v2    # "j":I
    .end local v3    # "address":J
    .restart local p0    # "address":J
    :cond_2
    sub-int/2addr v0, v1

    .line 1203
    :goto_1
    const/16 v2, 0x8

    if-lt v0, v2, :cond_3

    invoke-static {p0, p1}, Lcom/google/protobuf/UnsafeUtil;->getLong(J)J

    move-result-wide v2

    const-wide v4, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    .line 1204
    const-wide/16 v2, 0x8

    add-long/2addr p0, v2

    add-int/lit8 v0, v0, -0x8

    goto :goto_1

    .line 1205
    :cond_3
    sub-int v2, p2, v0

    return v2
.end method

.method private static unsafeEstimateConsecutiveAscii([BJI)I
    .locals 8
    .param p0, "bytes"    # [B
    .param p1, "offset"    # J
    .param p3, "maxChars"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10
        }
        names = {
            "bytes",
            "offset",
            "maxChars"
        }
    .end annotation

    .line 1142
    const/16 v0, 0x10

    if-ge p3, v0, :cond_0

    .line 1144
    const/4 v0, 0x0

    return v0

    .line 1152
    :cond_0
    long-to-int v0, p1

    and-int/lit8 v0, v0, 0x7

    rsub-int/lit8 v0, v0, 0x8

    .line 1154
    .local v0, "unaligned":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const-wide/16 v2, 0x1

    if-ge v1, v0, :cond_2

    .line 1155
    add-long/2addr v2, p1

    .end local p1    # "offset":J
    .local v2, "offset":J
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    if-gez p1, :cond_1

    .line 1156
    return v1

    .line 1154
    :cond_1
    add-int/lit8 v1, v1, 0x1

    move-wide p1, v2

    goto :goto_0

    .line 1160
    .end local v2    # "offset":J
    .restart local p1    # "offset":J
    :cond_2
    :goto_1
    add-int/lit8 v4, v1, 0x8

    if-gt v4, p3, :cond_4

    .line 1161
    sget-wide v4, Lcom/google/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    add-long/2addr v4, p1

    invoke-static {p0, v4, v5}, Lcom/google/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    move-result-wide v4

    const-wide v6, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_3

    .line 1164
    goto :goto_2

    .line 1166
    :cond_3
    const-wide/16 v4, 0x8

    add-long/2addr p1, v4

    .line 1160
    add-int/lit8 v1, v1, 0x8

    goto :goto_1

    .line 1169
    :cond_4
    :goto_2
    if-ge v1, p3, :cond_6

    .line 1170
    add-long v4, p1, v2

    .end local p1    # "offset":J
    .local v4, "offset":J
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result p1

    if-gez p1, :cond_5

    .line 1171
    return v1

    .line 1169
    :cond_5
    add-int/lit8 v1, v1, 0x1

    move-wide p1, v4

    goto :goto_2

    .line 1174
    .end local v4    # "offset":J
    .restart local p1    # "offset":J
    :cond_6
    return p3
.end method


# virtual methods
.method decodeUtf8([BII)Ljava/lang/String;
    .locals 3
    .param p1, "bytes"    # [B
    .param p2, "index"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "bytes",
            "index",
            "size"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1019
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, p2, p3, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 1023
    .local v0, "s":Ljava/lang/String;
    const v1, 0xfffd

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    .line 1024
    return-object v0

    .line 1032
    :cond_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1033
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    add-int v2, p2, p3

    invoke-static {p1, p2, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 1032
    invoke-static {v1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1034
    return-object v0

    .line 1037
    :cond_1
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method decodeUtf8Direct(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .locals 16
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "buffer",
            "index",
            "size"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1044
    move/from16 v0, p2

    move/from16 v1, p3

    or-int v2, v0, v1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    or-int/2addr v2, v3

    if-ltz v2, :cond_b

    .line 1048
    invoke-static/range {p1 .. p1}, Lcom/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    int-to-long v4, v0

    add-long/2addr v2, v4

    .line 1049
    .local v2, "address":J
    int-to-long v4, v1

    add-long/2addr v4, v2

    .line 1053
    .local v4, "addressLimit":J
    new-array v10, v1, [C

    .line 1054
    .local v10, "resultArr":[C
    const/4 v6, 0x0

    .line 1058
    .local v6, "resultPos":I
    :goto_0
    cmp-long v7, v2, v4

    const-wide/16 v12, 0x1

    if-gez v7, :cond_1

    .line 1059
    invoke-static {v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v7

    .line 1060
    .local v7, "b":B
    invoke-static {v7}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$100(B)Z

    move-result v8

    if-nez v8, :cond_0

    .line 1061
    goto :goto_1

    .line 1063
    :cond_0
    add-long/2addr v2, v12

    .line 1064
    add-int/lit8 v8, v6, 0x1

    .end local v6    # "resultPos":I
    .local v8, "resultPos":I
    invoke-static {v7, v10, v6}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$200(B[CI)V

    .line 1065
    .end local v7    # "b":B
    move v6, v8

    goto :goto_0

    .line 1067
    .end local v8    # "resultPos":I
    .restart local v6    # "resultPos":I
    :cond_1
    :goto_1
    move v11, v6

    .end local v6    # "resultPos":I
    .local v11, "resultPos":I
    :goto_2
    cmp-long v6, v2, v4

    if-gez v6, :cond_a

    .line 1068
    add-long v6, v2, v12

    move-wide v7, v6

    .end local v2    # "address":J
    .local v7, "address":J
    invoke-static {v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    .line 1069
    .local v6, "byte1":B
    invoke-static {v6}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$100(B)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1070
    add-int/lit8 v2, v11, 0x1

    .end local v11    # "resultPos":I
    .local v2, "resultPos":I
    invoke-static {v6, v10, v11}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$200(B[CI)V

    .line 1073
    :goto_3
    cmp-long v3, v7, v4

    if-gez v3, :cond_3

    .line 1074
    invoke-static {v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    .line 1075
    .local v3, "b":B
    invoke-static {v3}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$100(B)Z

    move-result v9

    if-nez v9, :cond_2

    .line 1076
    goto :goto_4

    .line 1078
    :cond_2
    add-long/2addr v7, v12

    .line 1079
    add-int/lit8 v9, v2, 0x1

    .end local v2    # "resultPos":I
    .local v9, "resultPos":I
    invoke-static {v3, v10, v2}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$200(B[CI)V

    .line 1080
    .end local v3    # "b":B
    move v2, v9

    goto :goto_3

    .line 1111
    .end local v6    # "byte1":B
    .end local v9    # "resultPos":I
    .restart local v2    # "resultPos":I
    :cond_3
    :goto_4
    move v11, v2

    move-wide v2, v7

    goto :goto_5

    .line 1081
    .end local v2    # "resultPos":I
    .restart local v6    # "byte1":B
    .restart local v11    # "resultPos":I
    :cond_4
    invoke-static {v6}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$300(B)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1082
    cmp-long v2, v7, v4

    if-gez v2, :cond_5

    .line 1085
    add-long v2, v7, v12

    .line 1086
    .end local v7    # "address":J
    .local v2, "address":J
    invoke-static {v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v7

    add-int/lit8 v8, v11, 0x1

    .line 1085
    .end local v11    # "resultPos":I
    .restart local v8    # "resultPos":I
    invoke-static {v6, v7, v10, v11}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$400(BB[CI)V

    move v11, v8

    goto :goto_5

    .line 1083
    .end local v2    # "address":J
    .end local v8    # "resultPos":I
    .restart local v7    # "address":J
    .restart local v11    # "resultPos":I
    :cond_5
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1087
    :cond_6
    invoke-static {v6}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$500(B)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 1088
    sub-long v2, v4, v12

    cmp-long v2, v7, v2

    if-gez v2, :cond_7

    .line 1091
    add-long v2, v7, v12

    .line 1093
    .end local v7    # "address":J
    .restart local v2    # "address":J
    invoke-static {v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v7

    add-long v8, v2, v12

    .line 1094
    .end local v2    # "address":J
    .local v8, "address":J
    invoke-static {v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    add-int/lit8 v3, v11, 0x1

    .line 1091
    .end local v11    # "resultPos":I
    .local v3, "resultPos":I
    invoke-static {v6, v7, v2, v10, v11}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$600(BBB[CI)V

    move v11, v3

    move-wide v2, v8

    goto :goto_5

    .line 1089
    .end local v3    # "resultPos":I
    .end local v8    # "address":J
    .restart local v7    # "address":J
    .restart local v11    # "resultPos":I
    :cond_7
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1098
    :cond_8
    const-wide/16 v2, 0x2

    sub-long v2, v4, v2

    cmp-long v2, v7, v2

    if-gez v2, :cond_9

    .line 1101
    add-long v2, v7, v12

    .line 1103
    .end local v7    # "address":J
    .restart local v2    # "address":J
    invoke-static {v7, v8}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v7

    add-long v8, v2, v12

    .line 1104
    .end local v2    # "address":J
    .restart local v8    # "address":J
    invoke-static {v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    add-long v14, v8, v12

    .line 1105
    .end local v8    # "address":J
    .local v14, "address":J
    invoke-static {v8, v9}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v9

    add-int/lit8 v3, v11, 0x1

    .line 1101
    .end local v11    # "resultPos":I
    .restart local v3    # "resultPos":I
    move v8, v2

    .restart local v11    # "resultPos":I
    invoke-static/range {v6 .. v11}, Lcom/google/protobuf/Utf8$DecodeUtil;->access$700(BBBB[CI)V

    .line 1109
    .end local v11    # "resultPos":I
    add-int/lit8 v3, v3, 0x1

    move v11, v3

    move-wide v2, v14

    .line 1111
    .end local v3    # "resultPos":I
    .end local v6    # "byte1":B
    .end local v14    # "address":J
    .restart local v2    # "address":J
    .restart local v11    # "resultPos":I
    :goto_5
    goto/16 :goto_2

    .line 1099
    .end local v2    # "address":J
    .restart local v6    # "byte1":B
    .restart local v7    # "address":J
    :cond_9
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2

    .line 1113
    .end local v6    # "byte1":B
    .end local v7    # "address":J
    .restart local v2    # "address":J
    :cond_a
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v6, v10, v7, v11}, Ljava/lang/String;-><init>([CII)V

    return-object v6

    .line 1045
    .end local v2    # "address":J
    .end local v4    # "addressLimit":J
    .end local v10    # "resultArr":[C
    .end local v11    # "resultPos":I
    :cond_b
    new-instance v2, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 1046
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method encodeUtf8(Ljava/lang/String;[BII)I
    .locals 1
    .param p1, "in"    # Ljava/lang/String;
    .param p2, "out"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "in",
            "out",
            "offset",
            "length"
        }
    .end annotation

    .line 1120
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/protobuf/Utf8$UnsafeProcessor;->encodeUtf8Naive(Ljava/lang/String;[BII)I

    move-result v0

    return v0
.end method

.method protected encodeUtf8Internal(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "in"    # Ljava/lang/String;
    .param p2, "out"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "in",
            "out"
        }
    .end annotation

    .line 1127
    invoke-virtual {p0, p1, p2}, Lcom/google/protobuf/Utf8$UnsafeProcessor;->encodeUtf8Naive(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 1128
    return-void
.end method

.method public isValidUtf8([BII)Z
    .locals 16
    .param p1, "bytes"    # [B
    .param p2, "index"    # I
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10
        }
        names = {
            "bytes",
            "index",
            "limit"
        }
    .end annotation

    .line 847
    move-object/from16 v0, p1

    move/from16 v1, p2

    or-int v2, v1, p3

    array-length v3, v0

    sub-int v3, v3, p3

    or-int/2addr v2, v3

    if-ltz v2, :cond_11

    .line 851
    int-to-long v2, v1

    .line 852
    .local v2, "offset":J
    sub-int v4, p3, v1

    .line 855
    .local v4, "remaining":I
    invoke-static {v0, v2, v3, v4}, Lcom/google/protobuf/Utf8$UnsafeProcessor;->unsafeEstimateConsecutiveAscii([BJI)I

    move-result v5

    .line 856
    .local v5, "skipped":I
    sub-int/2addr v4, v5

    .line 857
    int-to-long v6, v5

    add-long/2addr v2, v6

    .line 863
    :goto_0
    const/4 v6, 0x0

    .line 864
    .local v6, "byte1":I
    :goto_1
    const-wide/16 v7, 0x1

    if-lez v4, :cond_1

    add-long v9, v2, v7

    .end local v2    # "offset":J
    .local v9, "offset":J
    invoke-static {v0, v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    move v6, v2

    if-ltz v2, :cond_0

    add-int/lit8 v4, v4, -0x1

    move-wide v2, v9

    goto :goto_1

    :cond_0
    move-wide v2, v9

    .line 865
    .end local v9    # "offset":J
    .restart local v2    # "offset":J
    :cond_1
    if-nez v4, :cond_2

    .line 866
    const/4 v7, 0x1

    return v7

    .line 868
    :cond_2
    add-int/lit8 v4, v4, -0x1

    .line 871
    const/16 v9, -0x20

    const/16 v10, -0x41

    const/4 v11, 0x0

    if-ge v6, v9, :cond_6

    .line 873
    if-nez v4, :cond_3

    .line 875
    return v11

    .line 877
    :cond_3
    add-int/lit8 v4, v4, -0x1

    .line 881
    const/16 v9, -0x3e

    if-lt v6, v9, :cond_5

    add-long/2addr v7, v2

    .end local v2    # "offset":J
    .local v7, "offset":J
    invoke-static {v0, v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    if-le v2, v10, :cond_4

    move-wide v2, v7

    goto :goto_2

    :cond_4
    move-wide v2, v7

    goto :goto_4

    .line 882
    .end local v7    # "offset":J
    .restart local v2    # "offset":J
    :cond_5
    :goto_2
    return v11

    .line 884
    :cond_6
    const/16 v12, -0x10

    if-ge v6, v12, :cond_c

    .line 886
    const/4 v12, 0x2

    if-ge v4, v12, :cond_7

    .line 888
    return v11

    .line 890
    :cond_7
    add-int/lit8 v4, v4, -0x2

    .line 893
    add-long v12, v2, v7

    .end local v2    # "offset":J
    .local v12, "offset":J
    invoke-static {v0, v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    move v3, v2

    .local v3, "byte2":I
    if-gt v2, v10, :cond_b

    const/16 v2, -0x60

    if-ne v6, v9, :cond_8

    if-lt v3, v2, :cond_b

    :cond_8
    const/16 v9, -0x13

    if-ne v6, v9, :cond_9

    if-ge v3, v2, :cond_b

    :cond_9
    add-long/2addr v7, v12

    .line 899
    .end local v12    # "offset":J
    .restart local v7    # "offset":J
    invoke-static {v0, v12, v13}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    if-le v2, v10, :cond_a

    move-wide v12, v7

    goto :goto_3

    .line 902
    .end local v3    # "byte2":I
    :cond_a
    move-wide v2, v7

    goto :goto_4

    .line 900
    .end local v7    # "offset":J
    .restart local v3    # "byte2":I
    .restart local v12    # "offset":J
    :cond_b
    :goto_3
    return v11

    .line 904
    .end local v3    # "byte2":I
    .end local v12    # "offset":J
    .restart local v2    # "offset":J
    :cond_c
    const/4 v9, 0x3

    if-ge v4, v9, :cond_d

    .line 906
    return v11

    .line 908
    :cond_d
    add-int/lit8 v4, v4, -0x3

    .line 911
    add-long v12, v2, v7

    .end local v2    # "offset":J
    .restart local v12    # "offset":J
    invoke-static {v0, v2, v3}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    move v3, v2

    .restart local v3    # "byte2":I
    if-gt v2, v10, :cond_10

    shl-int/lit8 v2, v6, 0x1c

    add-int/lit8 v9, v3, 0x70

    add-int/2addr v2, v9

    shr-int/lit8 v2, v2, 0x1e

    if-nez v2, :cond_10

    add-long v14, v12, v7

    .line 918
    .end local v12    # "offset":J
    .local v14, "offset":J
    invoke-static {v0, v12, v13}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    if-gt v2, v10, :cond_f

    add-long v12, v14, v7

    .line 920
    .end local v14    # "offset":J
    .restart local v12    # "offset":J
    invoke-static {v0, v14, v15}, Lcom/google/protobuf/UnsafeUtil;->getByte([BJ)B

    move-result v2

    if-le v2, v10, :cond_e

    goto :goto_5

    :cond_e
    move-wide v2, v12

    .line 924
    .end local v3    # "byte2":I
    .end local v6    # "byte1":I
    .end local v12    # "offset":J
    .restart local v2    # "offset":J
    :goto_4
    goto/16 :goto_0

    .line 918
    .end local v2    # "offset":J
    .restart local v3    # "byte2":I
    .restart local v6    # "byte1":I
    .restart local v14    # "offset":J
    :cond_f
    move-wide v12, v14

    .line 921
    .end local v14    # "offset":J
    .restart local v12    # "offset":J
    :cond_10
    :goto_5
    return v11

    .line 848
    .end local v3    # "byte2":I
    .end local v4    # "remaining":I
    .end local v5    # "skipped":I
    .end local v6    # "byte1":I
    .end local v12    # "offset":J
    :cond_11
    new-instance v2, Ljava/lang/ArrayIndexOutOfBoundsException;

    array-length v3, v0

    .line 849
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Array length=%d, index=%d, limit=%d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected isValidUtf8BufferDirect(Ljava/nio/ByteBuffer;II)Z
    .locals 15
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "index"    # I
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x10,
            0x10
        }
        names = {
            "buffer",
            "index",
            "limit"
        }
    .end annotation

    .line 929
    move/from16 v0, p2

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 934
    or-int v1, v0, p3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    sub-int v2, v2, p3

    or-int/2addr v1, v2

    if-ltz v1, :cond_11

    .line 939
    invoke-static/range {p1 .. p1}, Lcom/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 940
    .local v1, "address":J
    sub-int v3, p3, v0

    .line 943
    .local v3, "remaining":I
    invoke-static {v1, v2, v3}, Lcom/google/protobuf/Utf8$UnsafeProcessor;->unsafeEstimateConsecutiveAscii(JI)I

    move-result v4

    .line 944
    .local v4, "skipped":I
    int-to-long v5, v4

    add-long/2addr v1, v5

    .line 945
    sub-int/2addr v3, v4

    .line 951
    :goto_0
    const/4 v5, 0x0

    .line 952
    .local v5, "byte1":I
    :goto_1
    const-wide/16 v6, 0x1

    if-lez v3, :cond_1

    add-long v8, v1, v6

    .end local v1    # "address":J
    .local v8, "address":J
    invoke-static {v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v1

    move v5, v1

    if-ltz v1, :cond_0

    add-int/lit8 v3, v3, -0x1

    move-wide v1, v8

    goto :goto_1

    :cond_0
    move-wide v1, v8

    .line 953
    .end local v8    # "address":J
    .restart local v1    # "address":J
    :cond_1
    if-nez v3, :cond_2

    .line 954
    const/4 v6, 0x1

    return v6

    .line 956
    :cond_2
    add-int/lit8 v3, v3, -0x1

    .line 958
    const/16 v8, -0x20

    const/16 v9, -0x41

    const/4 v10, 0x0

    if-ge v5, v8, :cond_6

    .line 961
    if-nez v3, :cond_3

    .line 963
    return v10

    .line 965
    :cond_3
    add-int/lit8 v3, v3, -0x1

    .line 969
    const/16 v8, -0x3e

    if-lt v5, v8, :cond_5

    add-long/2addr v6, v1

    .end local v1    # "address":J
    .local v6, "address":J
    invoke-static {v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v1

    if-le v1, v9, :cond_4

    move-wide v1, v6

    goto :goto_2

    :cond_4
    move-wide v1, v6

    goto :goto_4

    .line 970
    .end local v6    # "address":J
    .restart local v1    # "address":J
    :cond_5
    :goto_2
    return v10

    .line 972
    :cond_6
    const/16 v11, -0x10

    if-ge v5, v11, :cond_c

    .line 975
    const/4 v11, 0x2

    if-ge v3, v11, :cond_7

    .line 977
    return v10

    .line 979
    :cond_7
    add-int/lit8 v3, v3, -0x2

    .line 981
    add-long v11, v1, v6

    .end local v1    # "address":J
    .local v11, "address":J
    invoke-static {v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v1

    .line 982
    .local v1, "byte2":B
    if-gt v1, v9, :cond_b

    const/16 v2, -0x60

    if-ne v5, v8, :cond_8

    if-lt v1, v2, :cond_b

    :cond_8
    const/16 v8, -0x13

    if-ne v5, v8, :cond_9

    if-ge v1, v2, :cond_b

    :cond_9
    add-long/2addr v6, v11

    .line 988
    .end local v11    # "address":J
    .restart local v6    # "address":J
    invoke-static {v11, v12}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    if-le v2, v9, :cond_a

    move-wide v11, v6

    goto :goto_3

    .line 991
    .end local v1    # "byte2":B
    :cond_a
    move-wide v1, v6

    goto :goto_4

    .line 989
    .end local v6    # "address":J
    .restart local v1    # "byte2":B
    .restart local v11    # "address":J
    :cond_b
    :goto_3
    return v10

    .line 994
    .end local v11    # "address":J
    .local v1, "address":J
    :cond_c
    const/4 v8, 0x3

    if-ge v3, v8, :cond_d

    .line 996
    return v10

    .line 998
    :cond_d
    add-int/lit8 v3, v3, -0x3

    .line 1000
    add-long v11, v1, v6

    .end local v1    # "address":J
    .restart local v11    # "address":J
    invoke-static {v1, v2}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v1

    .line 1001
    .local v1, "byte2":B
    if-gt v1, v9, :cond_10

    shl-int/lit8 v2, v5, 0x1c

    add-int/lit8 v8, v1, 0x70

    add-int/2addr v2, v8

    shr-int/lit8 v2, v2, 0x1e

    if-nez v2, :cond_10

    add-long v13, v11, v6

    .line 1008
    .end local v11    # "address":J
    .local v13, "address":J
    invoke-static {v11, v12}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    if-gt v2, v9, :cond_f

    add-long v11, v13, v6

    .line 1010
    .end local v13    # "address":J
    .restart local v11    # "address":J
    invoke-static {v13, v14}, Lcom/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    if-le v2, v9, :cond_e

    goto :goto_5

    :cond_e
    move-wide v1, v11

    .line 1014
    .end local v5    # "byte1":I
    .end local v11    # "address":J
    .local v1, "address":J
    :goto_4
    goto/16 :goto_0

    .line 1008
    .local v1, "byte2":B
    .restart local v5    # "byte1":I
    .restart local v13    # "address":J
    :cond_f
    move-wide v11, v13

    .line 1011
    .end local v13    # "address":J
    .restart local v11    # "address":J
    :cond_10
    :goto_5
    return v10

    .line 935
    .end local v1    # "byte2":B
    .end local v3    # "remaining":I
    .end local v4    # "skipped":I
    .end local v5    # "byte1":I
    .end local v11    # "address":J
    :cond_11
    new-instance v1, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 936
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 930
    :cond_12
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "ByteBuffer must be direct"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
