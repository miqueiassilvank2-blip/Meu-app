.class public final Landroidx/media3/extractor/HevcConfig;
.super Ljava/lang/Object;
.source "HevcConfig.java"


# instance fields
.field public final bitdepthChroma:I

.field public final bitdepthLuma:I

.field public final codecs:Ljava/lang/String;

.field public final colorRange:I

.field public final colorSpace:I

.field public final colorTransfer:I

.field public final height:I

.field public final initializationData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field public final maxNumReorderPics:I

.field public final nalUnitLengthFieldLength:I

.field public final pixelWidthHeightRatio:F

.field public final stereoMode:I

.field public final vpsData:Landroidx/media3/container/NalUnitUtil$H265VpsData;

.field public final width:I


# direct methods
.method private constructor <init>(Ljava/util/List;IIIIIIIIIFILjava/lang/String;Landroidx/media3/container/NalUnitUtil$H265VpsData;)V
    .locals 0
    .param p2, "nalUnitLengthFieldLength"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "bitdepthLuma"    # I
    .param p6, "bitdepthChroma"    # I
    .param p7, "colorSpace"    # I
    .param p8, "colorRange"    # I
    .param p9, "colorTransfer"    # I
    .param p10, "stereoMode"    # I
    .param p11, "pixelWidthHeightRatio"    # F
    .param p12, "maxNumReorderPics"    # I
    .param p13, "codecs"    # Ljava/lang/String;
    .param p14, "vpsData"    # Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;IIIIIIIIIFI",
            "Ljava/lang/String;",
            "Landroidx/media3/container/NalUnitUtil$H265VpsData;",
            ")V"
        }
    .end annotation

    .line 272
    .local p1, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 273
    iput-object p1, p0, Landroidx/media3/extractor/HevcConfig;->initializationData:Ljava/util/List;

    .line 274
    iput p2, p0, Landroidx/media3/extractor/HevcConfig;->nalUnitLengthFieldLength:I

    .line 275
    iput p3, p0, Landroidx/media3/extractor/HevcConfig;->width:I

    .line 276
    iput p4, p0, Landroidx/media3/extractor/HevcConfig;->height:I

    .line 277
    iput p5, p0, Landroidx/media3/extractor/HevcConfig;->bitdepthLuma:I

    .line 278
    iput p6, p0, Landroidx/media3/extractor/HevcConfig;->bitdepthChroma:I

    .line 279
    iput p7, p0, Landroidx/media3/extractor/HevcConfig;->colorSpace:I

    .line 280
    iput p8, p0, Landroidx/media3/extractor/HevcConfig;->colorRange:I

    .line 281
    iput p9, p0, Landroidx/media3/extractor/HevcConfig;->colorTransfer:I

    .line 282
    iput p10, p0, Landroidx/media3/extractor/HevcConfig;->stereoMode:I

    .line 283
    iput p11, p0, Landroidx/media3/extractor/HevcConfig;->pixelWidthHeightRatio:F

    .line 284
    iput p12, p0, Landroidx/media3/extractor/HevcConfig;->maxNumReorderPics:I

    .line 285
    iput-object p13, p0, Landroidx/media3/extractor/HevcConfig;->codecs:Ljava/lang/String;

    .line 286
    iput-object p14, p0, Landroidx/media3/extractor/HevcConfig;->vpsData:Landroidx/media3/container/NalUnitUtil$H265VpsData;

    .line 287
    return-void
.end method

.method public static parse(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/HevcConfig;
    .locals 2
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 42
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroidx/media3/extractor/HevcConfig;->parseImpl(Landroidx/media3/common/util/ParsableByteArray;ZLandroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/extractor/HevcConfig;

    move-result-object v0

    return-object v0
.end method

.method private static parseImpl(Landroidx/media3/common/util/ParsableByteArray;ZLandroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/extractor/HevcConfig;
    .locals 34
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "layered"    # Z
    .param p2, "vpsData"    # Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 74
    move-object/from16 v1, p0

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    .line 75
    :try_start_0
    invoke-virtual {v1, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_0

    .line 77
    :cond_0
    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 79
    :goto_0
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v2

    and-int/lit8 v2, v2, 0x3

    .line 82
    .local v2, "lengthSizeMinusOne":I
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 83
    .local v3, "numberOfArrays":I
    const/4 v4, 0x0

    .line 84
    .local v4, "csdLength":I
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v5

    .line 85
    .local v5, "csdStartPosition":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_1
    if-ge v6, v3, :cond_2

    .line 86
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 87
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v7

    .line 88
    .local v7, "numberOfNalUnits":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_2
    if-ge v8, v7, :cond_1

    .line 89
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .line 90
    .local v9, "nalUnitLength":I
    add-int/lit8 v10, v9, 0x4

    add-int/2addr v4, v10

    .line 91
    invoke-virtual {v1, v9}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 88
    .end local v9    # "nalUnitLength":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 85
    .end local v7    # "numberOfNalUnits":I
    .end local v8    # "j":I
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 96
    .end local v6    # "i":I
    :cond_2
    invoke-virtual {v1, v5}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 97
    new-array v6, v4, [B

    .line 98
    .local v6, "buffer":[B
    const/4 v7, 0x0

    .line 99
    .local v7, "bufferPosition":I
    const/4 v8, -0x1

    .line 100
    .local v8, "width":I
    const/4 v9, -0x1

    .line 101
    .local v9, "height":I
    const/4 v10, -0x1

    .line 102
    .local v10, "bitdepthLuma":I
    const/4 v11, -0x1

    .line 103
    .local v11, "bitdepthChroma":I
    const/4 v12, -0x1

    .line 104
    .local v12, "colorSpace":I
    const/4 v13, -0x1

    .line 105
    .local v13, "colorRange":I
    const/4 v14, -0x1

    .line 106
    .local v14, "colorTransfer":I
    const/4 v15, -0x1

    .line 107
    .local v15, "stereoMode":I
    const/high16 v16, 0x3f800000    # 1.0f

    .line 108
    .local v16, "pixelWidthHeightRatio":F
    const/16 v17, -0x1

    .line 109
    .local v17, "maxNumReorderPics":I
    const/16 v18, 0x0

    .line 110
    .local v18, "codecs":Ljava/lang/String;
    move-object/from16 v19, p2

    .line 111
    .local v19, "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    const/16 v20, 0x0

    move/from16 v21, v11

    move v11, v8

    move/from16 v8, v20

    move/from16 v20, v17

    move/from16 v17, v14

    move/from16 v14, v21

    move-object/from16 v21, v18

    move-object/from16 v22, v19

    move/from16 v18, v15

    move/from16 v19, v16

    move v15, v12

    move/from16 v16, v13

    move v12, v9

    move v13, v10

    .end local v9    # "height":I
    .end local v10    # "bitdepthLuma":I
    .local v8, "i":I
    .local v11, "width":I
    .local v12, "height":I
    .local v13, "bitdepthLuma":I
    .local v14, "bitdepthChroma":I
    .local v15, "colorSpace":I
    .local v16, "colorRange":I
    .local v17, "colorTransfer":I
    .local v18, "stereoMode":I
    .local v19, "pixelWidthHeightRatio":F
    .local v20, "maxNumReorderPics":I
    .local v21, "codecs":Ljava/lang/String;
    .local v22, "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :goto_3
    if-ge v8, v3, :cond_a

    .line 112
    nop

    .line 113
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v9

    and-int/lit8 v9, v9, 0x3f

    .line 114
    .local v9, "nalUnitType":I
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v10

    .line 115
    .local v10, "numberOfNalUnits":I
    const/16 v23, 0x0

    move/from16 v24, v2

    move-object/from16 v0, v22

    move/from16 v2, v23

    .end local v22    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v0, "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v2, "j":I
    .local v24, "lengthSizeMinusOne":I
    :goto_4
    if-ge v2, v10, :cond_9

    .line 116
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v22

    move/from16 v25, v22

    .line 117
    .local v25, "nalUnitLength":I
    move/from16 v22, v2

    .end local v2    # "j":I
    .local v22, "j":I
    sget-object v2, Landroidx/media3/container/NalUnitUtil;->NAL_START_CODE:[B

    move/from16 v26, v3

    .end local v3    # "numberOfArrays":I
    .local v26, "numberOfArrays":I
    sget-object v3, Landroidx/media3/container/NalUnitUtil;->NAL_START_CODE:[B

    array-length v3, v3

    move/from16 v27, v4

    .end local v4    # "csdLength":I
    .local v27, "csdLength":I
    const/4 v4, 0x0

    invoke-static {v2, v4, v6, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 123
    sget-object v2, Landroidx/media3/container/NalUnitUtil;->NAL_START_CODE:[B

    array-length v2, v2

    add-int/2addr v7, v2

    .line 124
    nop

    .line 125
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v3

    .line 124
    move/from16 v4, v25

    .end local v25    # "nalUnitLength":I
    .local v4, "nalUnitLength":I
    invoke-static {v2, v3, v6, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 126
    const/16 v2, 0x20

    if-ne v9, v2, :cond_3

    if-nez v22, :cond_3

    .line 127
    add-int v2, v7, v4

    .line 128
    invoke-static {v6, v7, v2}, Landroidx/media3/container/NalUnitUtil;->parseH265VpsNalUnit([BII)Landroidx/media3/container/NalUnitUtil$H265VpsData;

    move-result-object v2

    move-object v0, v2

    goto/16 :goto_7

    .line 130
    :cond_3
    const/16 v2, 0x21

    if-ne v9, v2, :cond_5

    if-nez v22, :cond_5

    .line 131
    add-int v2, v7, v4

    .line 132
    invoke-static {v6, v7, v2, v0}, Landroidx/media3/container/NalUnitUtil;->parseH265SpsNalUnit([BIILandroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/container/NalUnitUtil$H265SpsData;

    move-result-object v2

    .line 134
    .local v2, "spsData":Landroidx/media3/container/NalUnitUtil$H265SpsData;
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->width:I

    move v11, v3

    .line 135
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->height:I

    move v12, v3

    .line 136
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->bitDepthLumaMinus8:I

    add-int/lit8 v13, v3, 0x8

    .line 137
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->bitDepthChromaMinus8:I

    add-int/lit8 v14, v3, 0x8

    .line 138
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->colorSpace:I

    move v15, v3

    .line 139
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->colorRange:I

    move/from16 v16, v3

    .line 140
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->colorTransfer:I

    move/from16 v17, v3

    .line 141
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->pixelWidthHeightRatio:F

    move/from16 v19, v3

    .line 142
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->maxNumReorderPics:I

    move/from16 v20, v3

    .line 144
    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    if-eqz v3, :cond_4

    .line 145
    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->generalProfileSpace:I

    move/from16 v28, v3

    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget-boolean v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->generalTierFlag:Z

    move/from16 v29, v3

    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->generalProfileIdc:I

    move/from16 v30, v3

    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->generalProfileCompatibilityFlags:I

    move/from16 v31, v3

    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget-object v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->constraintBytes:[I

    move-object/from16 v32, v3

    iget-object v3, v2, Landroidx/media3/container/NalUnitUtil$H265SpsData;->profileTierLevel:Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;

    iget v3, v3, Landroidx/media3/container/NalUnitUtil$H265ProfileTierLevel;->generalLevelIdc:I

    .line 146
    move/from16 v33, v3

    invoke-static/range {v28 .. v33}, Landroidx/media3/common/util/CodecSpecificDataUtil;->buildHevcCodecString(IZII[II)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v21, v3

    .line 154
    .end local v2    # "spsData":Landroidx/media3/container/NalUnitUtil$H265SpsData;
    :cond_4
    goto :goto_7

    :cond_5
    const/16 v2, 0x27

    if-ne v9, v2, :cond_8

    if-nez v22, :cond_8

    .line 155
    add-int v2, v7, v4

    .line 156
    invoke-static {v6, v7, v2}, Landroidx/media3/container/NalUnitUtil;->parseH265Sei3dRefDisplayInfo([BII)Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;

    move-result-object v2

    .line 158
    .local v2, "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    if-eqz v2, :cond_7

    if-eqz v0, :cond_7

    .line 160
    iget v3, v2, Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;->leftViewId:I

    move-object/from16 v25, v2

    .end local v2    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    .local v25, "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    iget-object v2, v0, Landroidx/media3/container/NalUnitUtil$H265VpsData;->layerInfos:Lcom/google/common/collect/ImmutableList;

    move-object/from16 v29, v0

    const/4 v0, 0x0

    .end local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v29, "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    invoke-virtual {v2, v0}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/container/NalUnitUtil$H265LayerInfo;

    iget v0, v0, Landroidx/media3/container/NalUnitUtil$H265LayerInfo;->viewId:I

    if-ne v3, v0, :cond_6

    .line 161
    const/4 v0, 0x4

    goto :goto_5

    .line 162
    :cond_6
    const/4 v0, 0x5

    :goto_5
    move/from16 v18, v0

    move-object/from16 v0, v29

    goto :goto_7

    .line 158
    .end local v25    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    .end local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v2    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    :cond_7
    move-object/from16 v29, v0

    move-object/from16 v25, v2

    .end local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v2    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    .restart local v25    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    .restart local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    goto :goto_6

    .line 154
    .end local v25    # "seiData":Landroidx/media3/container/NalUnitUtil$H265Sei3dRefDisplayInfoData;
    .end local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :cond_8
    move-object/from16 v29, v0

    .line 165
    .end local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :goto_6
    move-object/from16 v0, v29

    .end local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :goto_7
    add-int/2addr v7, v4

    .line 166
    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 115
    .end local v4    # "nalUnitLength":I
    add-int/lit8 v2, v22, 0x1

    move/from16 v3, v26

    move/from16 v4, v27

    .end local v22    # "j":I
    .local v2, "j":I
    goto/16 :goto_4

    .end local v26    # "numberOfArrays":I
    .end local v27    # "csdLength":I
    .restart local v3    # "numberOfArrays":I
    .local v4, "csdLength":I
    :cond_9
    move-object/from16 v29, v0

    move/from16 v22, v2

    move/from16 v26, v3

    move/from16 v27, v4

    .line 111
    .end local v0    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v2    # "j":I
    .end local v3    # "numberOfArrays":I
    .end local v4    # "csdLength":I
    .end local v9    # "nalUnitType":I
    .end local v10    # "numberOfNalUnits":I
    .restart local v26    # "numberOfArrays":I
    .restart local v27    # "csdLength":I
    .restart local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, v24

    move-object/from16 v22, v29

    const/4 v0, 0x4

    goto/16 :goto_3

    .end local v24    # "lengthSizeMinusOne":I
    .end local v26    # "numberOfArrays":I
    .end local v27    # "csdLength":I
    .end local v29    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v2, "lengthSizeMinusOne":I
    .restart local v3    # "numberOfArrays":I
    .restart local v4    # "csdLength":I
    .local v22, "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :cond_a
    move/from16 v24, v2

    move/from16 v26, v3

    move/from16 v27, v4

    .line 171
    .end local v2    # "lengthSizeMinusOne":I
    .end local v3    # "numberOfArrays":I
    .end local v4    # "csdLength":I
    .end local v8    # "i":I
    .restart local v24    # "lengthSizeMinusOne":I
    .restart local v26    # "numberOfArrays":I
    .restart local v27    # "csdLength":I
    if-nez v27, :cond_b

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_8

    :cond_b
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_8
    move-object v9, v0

    .line 172
    .local v9, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    new-instance v8, Landroidx/media3/extractor/HevcConfig;

    add-int/lit8 v10, v24, 0x1

    invoke-direct/range {v8 .. v22}, Landroidx/media3/extractor/HevcConfig;-><init>(Ljava/util/List;IIIIIIIIIFILjava/lang/String;Landroidx/media3/container/NalUnitUtil$H265VpsData;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v8

    .line 187
    .end local v5    # "csdStartPosition":I
    .end local v6    # "buffer":[B
    .end local v7    # "bufferPosition":I
    .end local v9    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v11    # "width":I
    .end local v12    # "height":I
    .end local v13    # "bitdepthLuma":I
    .end local v14    # "bitdepthChroma":I
    .end local v15    # "colorSpace":I
    .end local v16    # "colorRange":I
    .end local v17    # "colorTransfer":I
    .end local v18    # "stereoMode":I
    .end local v19    # "pixelWidthHeightRatio":F
    .end local v20    # "maxNumReorderPics":I
    .end local v21    # "codecs":Ljava/lang/String;
    .end local v22    # "currentVpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v24    # "lengthSizeMinusOne":I
    .end local v26    # "numberOfArrays":I
    .end local v27    # "csdLength":I
    :catch_0
    move-exception v0

    .line 188
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error parsing"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 189
    if-eqz p1, :cond_c

    const-string v3, "L-HEVC config"

    goto :goto_9

    :cond_c
    const-string v3, "HEVC config"

    :goto_9
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 188
    invoke-static {v2, v0}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v2

    throw v2
.end method

.method public static parseLayered(Landroidx/media3/common/util/ParsableByteArray;Landroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/extractor/HevcConfig;
    .locals 1
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "vpsData"    # Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 56
    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Landroidx/media3/extractor/HevcConfig;->parseImpl(Landroidx/media3/common/util/ParsableByteArray;ZLandroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/extractor/HevcConfig;

    move-result-object v0

    return-object v0
.end method
