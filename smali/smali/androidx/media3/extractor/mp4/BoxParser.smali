.class public final Landroidx/media3/extractor/mp4/BoxParser;
.super Ljava/lang/Object;
.source "BoxParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/extractor/mp4/BoxParser$TkhdData;,
        Landroidx/media3/extractor/mp4/BoxParser$MdhdData;,
        Landroidx/media3/extractor/mp4/BoxParser$StsdData;,
        Landroidx/media3/extractor/mp4/BoxParser$StszSampleSizeBox;,
        Landroidx/media3/extractor/mp4/BoxParser$Stz2SampleSizeBox;,
        Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;,
        Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;,
        Landroidx/media3/extractor/mp4/BoxParser$VexuData;,
        Landroidx/media3/extractor/mp4/BoxParser$EyesData;,
        Landroidx/media3/extractor/mp4/BoxParser$StriData;,
        Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    }
.end annotation


# static fields
.field private static final MAX_GAPLESS_TRIM_SIZE_SAMPLES:I = 0x4

.field private static final TAG:Ljava/lang/String; = "BoxParsers"

.field private static final TYPE_clcp:I = 0x636c6370

.field private static final TYPE_mdta:I = 0x6d647461

.field private static final TYPE_meta:I = 0x6d657461

.field private static final TYPE_nclc:I = 0x6e636c63

.field private static final TYPE_nclx:I = 0x6e636c78

.field private static final TYPE_sbtl:I = 0x7362746c

.field private static final TYPE_soun:I = 0x736f756e

.field private static final TYPE_subt:I = 0x73756274

.field private static final TYPE_text:I = 0x74657874

.field private static final TYPE_vide:I = 0x76696465

.field private static final opusMagic:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 108
    const-string v0, "OpusHead"

    invoke-static {v0}, Landroidx/media3/common/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Landroidx/media3/extractor/mp4/BoxParser;->opusMagic:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 2333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2335
    return-void
.end method

.method private static allocateHdrStaticInfo()Ljava/nio/ByteBuffer;
    .locals 2

    .line 1667
    const/16 v0, 0x19

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private static canApplyEditWithGaplessInfo([JJJJ)Z
    .locals 7
    .param p0, "timestamps"    # [J
    .param p1, "duration"    # J
    .param p3, "editStartTime"    # J
    .param p5, "editEndTime"    # J

    .line 2323
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 2324
    .local v0, "lastIndex":I
    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Landroidx/media3/common/util/Util;->constrainValue(III)I

    move-result v4

    .line 2325
    .local v4, "latestDelayIndex":I
    array-length v5, p0

    sub-int/2addr v5, v2

    .line 2326
    invoke-static {v5, v3, v0}, Landroidx/media3/common/util/Util;->constrainValue(III)I

    move-result v2

    .line 2327
    .local v2, "earliestPaddingIndex":I
    aget-wide v5, p0, v3

    cmp-long v5, v5, p3

    if-gtz v5, :cond_0

    aget-wide v5, p0, v4

    cmp-long v5, p3, v5

    if-gez v5, :cond_0

    aget-wide v5, p0, v2

    cmp-long v5, v5, p5

    if-gez v5, :cond_0

    cmp-long v5, p5, p1

    if-gtz v5, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    return v1
.end method

.method private static findBoxPosition(Landroidx/media3/common/util/ParsableByteArray;III)I
    .locals 6
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "boxType"    # I
    .param p2, "parentBoxPosition"    # I
    .param p3, "parentBoxSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 2061
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 2062
    .local v0, "childAtomPosition":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt v0, p2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2063
    :goto_1
    sub-int v3, v0, p2

    if-ge v3, p3, :cond_3

    .line 2064
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2065
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 2066
    .local v3, "childAtomSize":I
    if-lez v3, :cond_1

    move v4, v1

    goto :goto_2

    :cond_1
    move v4, v2

    :goto_2
    const-string v5, "childAtomSize must be positive"

    invoke-static {v4, v5}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2067
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 2068
    .local v4, "childType":I
    if-ne v4, p1, :cond_2

    .line 2069
    return v0

    .line 2071
    :cond_2
    add-int/2addr v0, v3

    .line 2072
    .end local v3    # "childAtomSize":I
    .end local v4    # "childType":I
    goto :goto_1

    .line 2073
    :cond_3
    const/4 v1, -0x1

    return v1
.end method

.method private static getTrackTypeForHdlr(I)I
    .locals 1
    .param p0, "hdlr"    # I

    .line 936
    const v0, 0x736f756e

    if-ne p0, v0, :cond_0

    .line 937
    const/4 v0, 0x1

    return v0

    .line 938
    :cond_0
    const v0, 0x76696465

    if-ne p0, v0, :cond_1

    .line 939
    const/4 v0, 0x2

    return v0

    .line 940
    :cond_1
    const v0, 0x74657874

    if-eq p0, v0, :cond_4

    const v0, 0x7362746c

    if-eq p0, v0, :cond_4

    const v0, 0x73756274

    if-eq p0, v0, :cond_4

    const v0, 0x636c6370

    if-ne p0, v0, :cond_2

    goto :goto_0

    .line 942
    :cond_2
    const v0, 0x6d657461

    if-ne p0, v0, :cond_3

    .line 943
    const/4 v0, 0x5

    return v0

    .line 945
    :cond_3
    const/4 v0, -0x1

    return v0

    .line 941
    :cond_4
    :goto_0
    const/4 v0, 0x3

    return v0
.end method

.method public static maybeSkipRemainingMetaBoxHeaderBytes(Landroidx/media3/common/util/ParsableByteArray;)V
    .locals 3
    .param p0, "meta"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 296
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 301
    .local v0, "endPosition":I
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 302
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    const v2, 0x68646c72    # 4.3148E24f

    if-eq v1, v2, :cond_0

    .line 303
    add-int/lit8 v0, v0, 0x4

    .line 305
    :cond_0
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 306
    return-void
.end method

.method private static parseAudioSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIILjava/lang/String;ZLandroidx/media3/common/DrmInitData;Landroidx/media3/extractor/mp4/BoxParser$StsdData;I)V
    .locals 28
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "size"    # I
    .param p4, "trackId"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "isQuickTime"    # Z
    .param p7, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p8, "out"    # Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .param p9, "entryIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1735
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    add-int/lit8 v8, v2, 0x8

    const/16 v9, 0x8

    add-int/2addr v8, v9

    invoke-virtual {v0, v8}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1737
    const/4 v8, 0x0

    .line 1738
    .local v8, "quickTimeSoundDescriptionVersion":I
    const/4 v10, 0x6

    if-eqz p6, :cond_0

    .line 1739
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v8

    .line 1740
    invoke-virtual {v0, v10}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    goto :goto_0

    .line 1742
    :cond_0
    invoke-virtual {v0, v9}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1747
    :goto_0
    const/4 v11, 0x0

    .line 1748
    .local v11, "sampleRateMlp":I
    const/4 v12, -0x1

    .line 1749
    .local v12, "pcmEncoding":I
    const/4 v13, 0x0

    .line 1750
    .local v13, "codecs":Ljava/lang/String;
    const/4 v14, 0x0

    .line 1752
    .local v14, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    const/16 v15, 0x10

    const/4 v10, 0x2

    const/4 v9, 0x1

    if-eqz v8, :cond_d

    if-ne v8, v9, :cond_1

    move/from16 v23, v10

    move/from16 v22, v11

    goto/16 :goto_7

    .line 1764
    :cond_1
    if-ne v8, v10, :cond_c

    .line 1765
    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1767
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readDouble()D

    move-result-wide v20

    move/from16 v23, v10

    move/from16 v22, v11

    .end local v11    # "sampleRateMlp":I
    .local v22, "sampleRateMlp":I
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    long-to-int v10, v10

    .line 1768
    .local v10, "sampleRate":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v11

    .line 1770
    .local v11, "channelCount":I
    const/4 v9, 0x4

    invoke-virtual {v0, v9}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1771
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v9

    .line 1772
    .local v9, "bitsPerSample":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v16

    .line 1773
    .local v16, "formatSpecificFlags":I
    and-int/lit8 v21, v16, 0x1

    if-eqz v21, :cond_2

    const/16 v21, 0x1

    goto :goto_1

    :cond_2
    const/16 v21, 0x0

    .line 1774
    .local v21, "isFloat":Z
    :goto_1
    and-int/lit8 v24, v16, 0x2

    if-eqz v24, :cond_3

    const/16 v24, 0x1

    goto :goto_2

    :cond_3
    const/16 v24, 0x0

    .line 1775
    .local v24, "isBigEndian":Z
    :goto_2
    if-nez v21, :cond_a

    .line 1776
    const/16 v15, 0x8

    if-ne v9, v15, :cond_4

    .line 1777
    const/4 v12, 0x3

    goto :goto_6

    .line 1778
    :cond_4
    const/16 v15, 0x10

    if-ne v9, v15, :cond_6

    .line 1779
    if-eqz v24, :cond_5

    const/high16 v15, 0x10000000

    goto :goto_3

    :cond_5
    move/from16 v15, v23

    :goto_3
    move v12, v15

    goto :goto_6

    .line 1780
    :cond_6
    const/16 v15, 0x18

    if-ne v9, v15, :cond_8

    .line 1781
    if-eqz v24, :cond_7

    const/high16 v15, 0x50000000

    goto :goto_4

    :cond_7
    const/16 v15, 0x15

    :goto_4
    move v12, v15

    goto :goto_6

    .line 1782
    :cond_8
    const/16 v15, 0x20

    if-ne v9, v15, :cond_b

    .line 1783
    if-eqz v24, :cond_9

    const/high16 v15, 0x60000000

    goto :goto_5

    :cond_9
    const/16 v15, 0x16

    :goto_5
    move v12, v15

    goto :goto_6

    .line 1785
    :cond_a
    const/16 v15, 0x20

    if-ne v9, v15, :cond_b

    .line 1786
    const/4 v12, 0x4

    .line 1788
    :cond_b
    :goto_6
    const/16 v15, 0x8

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1789
    .end local v9    # "bitsPerSample":I
    .end local v16    # "formatSpecificFlags":I
    .end local v21    # "isFloat":Z
    .end local v24    # "isBigEndian":Z
    move/from16 v9, v22

    goto :goto_8

    .line 1791
    .end local v10    # "sampleRate":I
    .end local v22    # "sampleRateMlp":I
    .local v11, "sampleRateMlp":I
    :cond_c
    return-void

    .line 1752
    :cond_d
    move/from16 v23, v10

    move/from16 v22, v11

    .line 1753
    .end local v11    # "sampleRateMlp":I
    .restart local v22    # "sampleRateMlp":I
    :goto_7
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v11

    .line 1754
    .local v11, "channelCount":I
    const/4 v9, 0x6

    invoke-virtual {v0, v9}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1756
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedFixedPoint1616()I

    move-result v10

    .line 1758
    .restart local v10    # "sampleRate":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v9

    const/16 v18, 0x4

    add-int/lit8 v9, v9, -0x4

    invoke-virtual {v0, v9}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1759
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v9

    .line 1761
    .end local v22    # "sampleRateMlp":I
    .local v9, "sampleRateMlp":I
    const/4 v15, 0x1

    if-ne v8, v15, :cond_e

    .line 1762
    const/16 v15, 0x10

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1797
    :cond_e
    :goto_8
    const v15, 0x69616d66

    if-ne v1, v15, :cond_f

    .line 1798
    const/4 v11, -0x1

    .line 1799
    const/4 v10, -0x1

    .line 1802
    :cond_f
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v15

    .line 1803
    .local v15, "childPosition":I
    move/from16 v17, v8

    .end local v8    # "quickTimeSoundDescriptionVersion":I
    .local v17, "quickTimeSoundDescriptionVersion":I
    const v8, 0x656e6361

    move/from16 v21, v10

    .end local v10    # "sampleRate":I
    .local v21, "sampleRate":I
    if-ne v1, v8, :cond_12

    .line 1805
    nop

    .line 1806
    invoke-static {v0, v2, v3}, Landroidx/media3/extractor/mp4/BoxParser;->parseSampleEntryEncryptionData(Landroidx/media3/common/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v8

    .line 1807
    .local v8, "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v8, :cond_11

    .line 1808
    iget-object v10, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1810
    .end local p1    # "atomType":I
    .local v1, "atomType":I
    if-nez v6, :cond_10

    .line 1811
    const/4 v10, 0x0

    goto :goto_9

    .line 1812
    :cond_10
    iget-object v10, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    iget-object v10, v10, Landroidx/media3/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v6, v10}, Landroidx/media3/common/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Landroidx/media3/common/DrmInitData;

    move-result-object v10

    :goto_9
    nop

    .line 1813
    .end local p7    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .local v10, "drmInitData":Landroidx/media3/common/DrmInitData;
    iget-object v6, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->trackEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move/from16 p1, v1

    .end local v1    # "atomType":I
    .restart local p1    # "atomType":I
    iget-object v1, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    aput-object v1, v6, p9

    move/from16 v1, p1

    move-object v6, v10

    .line 1815
    .end local v10    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .end local p1    # "atomType":I
    .restart local v1    # "atomType":I
    .local v6, "drmInitData":Landroidx/media3/common/DrmInitData;
    :cond_11
    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1823
    .end local v8    # "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    :cond_12
    const/4 v8, 0x0

    .line 1824
    .local v8, "mimeType":Ljava/lang/String;
    const v10, 0x61632d33

    const/4 v2, -0x1

    if-ne v1, v10, :cond_13

    .line 1825
    const-string v8, "audio/ac3"

    goto/16 :goto_c

    .line 1826
    :cond_13
    const v10, 0x65632d33

    if-ne v1, v10, :cond_14

    .line 1827
    const-string v8, "audio/eac3"

    goto/16 :goto_c

    .line 1828
    :cond_14
    const v10, 0x61632d34

    if-ne v1, v10, :cond_15

    .line 1829
    const-string v8, "audio/ac4"

    goto/16 :goto_c

    .line 1830
    :cond_15
    const v10, 0x64747363

    if-ne v1, v10, :cond_16

    .line 1831
    const-string v8, "audio/vnd.dts"

    goto/16 :goto_c

    .line 1832
    :cond_16
    const v10, 0x64747368

    if-eq v1, v10, :cond_29

    const v10, 0x6474736c

    if-ne v1, v10, :cond_17

    goto/16 :goto_b

    .line 1834
    :cond_17
    const v10, 0x64747365

    if-ne v1, v10, :cond_18

    .line 1835
    const-string v8, "audio/vnd.dts.hd;profile=lbr"

    goto/16 :goto_c

    .line 1836
    :cond_18
    const v10, 0x64747378

    if-ne v1, v10, :cond_19

    .line 1837
    const-string v8, "audio/vnd.dts.uhd;profile=p2"

    goto/16 :goto_c

    .line 1838
    :cond_19
    const v10, 0x73616d72

    if-ne v1, v10, :cond_1a

    .line 1839
    const-string v8, "audio/3gpp"

    goto/16 :goto_c

    .line 1840
    :cond_1a
    const v10, 0x73617762

    if-ne v1, v10, :cond_1b

    .line 1841
    const-string v8, "audio/amr-wb"

    goto/16 :goto_c

    .line 1842
    :cond_1b
    const v10, 0x736f7774

    if-ne v1, v10, :cond_1c

    .line 1843
    const-string v8, "audio/raw"

    .line 1844
    const/4 v12, 0x2

    goto/16 :goto_c

    .line 1845
    :cond_1c
    const v10, 0x74776f73

    if-ne v1, v10, :cond_1d

    .line 1846
    const-string v8, "audio/raw"

    .line 1847
    const/high16 v12, 0x10000000

    goto/16 :goto_c

    .line 1848
    :cond_1d
    const v10, 0x6c70636d

    if-ne v1, v10, :cond_1e

    .line 1849
    const-string v8, "audio/raw"

    .line 1850
    if-ne v12, v2, :cond_2a

    .line 1851
    const/4 v12, 0x2

    goto :goto_c

    .line 1853
    :cond_1e
    const v10, 0x2e6d7032

    if-eq v1, v10, :cond_28

    const v10, 0x2e6d7033

    if-ne v1, v10, :cond_1f

    goto :goto_a

    .line 1855
    :cond_1f
    const v10, 0x6d686131

    if-ne v1, v10, :cond_20

    .line 1856
    const-string v8, "audio/mha1"

    goto :goto_c

    .line 1857
    :cond_20
    const v10, 0x6d686d31

    if-ne v1, v10, :cond_21

    .line 1858
    const-string v8, "audio/mhm1"

    goto :goto_c

    .line 1859
    :cond_21
    const v10, 0x616c6163

    if-ne v1, v10, :cond_22

    .line 1860
    const-string v8, "audio/alac"

    goto :goto_c

    .line 1861
    :cond_22
    const v10, 0x616c6177

    if-ne v1, v10, :cond_23

    .line 1862
    const-string v8, "audio/g711-alaw"

    goto :goto_c

    .line 1863
    :cond_23
    const v10, 0x756c6177

    if-ne v1, v10, :cond_24

    .line 1864
    const-string v8, "audio/g711-mlaw"

    goto :goto_c

    .line 1865
    :cond_24
    const v10, 0x4f707573

    if-ne v1, v10, :cond_25

    .line 1866
    const-string v8, "audio/opus"

    goto :goto_c

    .line 1867
    :cond_25
    const v10, 0x664c6143

    if-ne v1, v10, :cond_26

    .line 1868
    const-string v8, "audio/flac"

    goto :goto_c

    .line 1869
    :cond_26
    const v10, 0x6d6c7061

    if-ne v1, v10, :cond_27

    .line 1870
    const-string v8, "audio/true-hd"

    goto :goto_c

    .line 1871
    :cond_27
    const v10, 0x69616d66

    if-ne v1, v10, :cond_2a

    .line 1872
    const-string v8, "audio/iamf"

    goto :goto_c

    .line 1854
    :cond_28
    :goto_a
    const-string v8, "audio/mpeg"

    goto :goto_c

    .line 1833
    :cond_29
    :goto_b
    const-string v8, "audio/vnd.dts.hd"

    .line 1875
    :cond_2a
    :goto_c
    const/4 v10, 0x0

    move v2, v15

    move-object v15, v14

    move-object v14, v13

    move v13, v11

    move-object v11, v10

    move/from16 v10, v21

    .line 1876
    .end local v21    # "sampleRate":I
    .local v2, "childPosition":I
    .local v10, "sampleRate":I
    .local v11, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v13, "channelCount":I
    .local v14, "codecs":Ljava/lang/String;
    .local v15, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    :goto_d
    move/from16 v16, v1

    .end local v1    # "atomType":I
    .local v16, "atomType":I
    sub-int v1, v2, p2

    if-ge v1, v3, :cond_44

    .line 1877
    invoke-virtual {v0, v2}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1878
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1879
    .local v1, "childAtomSize":I
    if-lez v1, :cond_2b

    const/4 v3, 0x1

    goto :goto_e

    :cond_2b
    const/4 v3, 0x0

    :goto_e
    move-object/from16 v21, v15

    .end local v15    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .local v21, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    const-string v15, "childAtomSize must be positive"

    invoke-static {v3, v15}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1880
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 1881
    .local v3, "childAtomType":I
    const v15, 0x6d686143

    if-ne v3, v15, :cond_2e

    .line 1885
    add-int/lit8 v15, v2, 0x8

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1886
    const/4 v15, 0x1

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1887
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v24

    .line 1888
    .local v24, "mpeghProfileLevelIndication":I
    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1890
    const-string v15, "audio/mhm1"

    invoke-static {v8, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_2c

    .line 1891
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    move/from16 v25, v12

    .end local v12    # "pcmEncoding":I
    .local v25, "pcmEncoding":I
    const-string v12, "mhm1.%02X"

    invoke-static {v12, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    goto :goto_f

    .line 1892
    .end local v25    # "pcmEncoding":I
    .restart local v12    # "pcmEncoding":I
    :cond_2c
    move/from16 v25, v12

    .end local v12    # "pcmEncoding":I
    .restart local v25    # "pcmEncoding":I
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v15, "mha1.%02X"

    invoke-static {v15, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    :goto_f
    nop

    .line 1893
    .end local v14    # "codecs":Ljava/lang/String;
    .local v12, "codecs":Ljava/lang/String;
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v14

    .line 1894
    .local v14, "mpegh3daConfigLength":I
    new-array v15, v14, [B

    .line 1895
    .local v15, "initializationDataBytes":[B
    move-object/from16 v26, v12

    const/4 v12, 0x0

    .end local v12    # "codecs":Ljava/lang/String;
    .local v26, "codecs":Ljava/lang/String;
    invoke-virtual {v0, v15, v12, v14}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1897
    if-nez v11, :cond_2d

    .line 1898
    invoke-static {v15}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    goto :goto_10

    .line 1902
    :cond_2d
    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v12, v27

    check-cast v12, [B

    invoke-static {v15, v12}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    .line 1904
    .end local v14    # "mpegh3daConfigLength":I
    .end local v15    # "initializationDataBytes":[B
    .end local v24    # "mpeghProfileLevelIndication":I
    :goto_10
    move-object/from16 v15, v21

    move-object/from16 v14, v26

    const/16 v20, 0x1

    move/from16 v26, v9

    goto/16 :goto_18

    .end local v25    # "pcmEncoding":I
    .end local v26    # "codecs":Ljava/lang/String;
    .local v12, "pcmEncoding":I
    .local v14, "codecs":Ljava/lang/String;
    :cond_2e
    move/from16 v25, v12

    .end local v12    # "pcmEncoding":I
    .restart local v25    # "pcmEncoding":I
    const v12, 0x6d686150

    if-ne v3, v12, :cond_31

    .line 1907
    add-int/lit8 v12, v2, 0x8

    invoke-virtual {v0, v12}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1908
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v12

    .line 1909
    .local v12, "numCompatibleSets":I
    if-lez v12, :cond_30

    .line 1910
    new-array v15, v12, [B

    .line 1911
    .local v15, "mpeghCompatibleProfileLevelSet":[B
    move-object/from16 v24, v14

    const/4 v14, 0x0

    .end local v14    # "codecs":Ljava/lang/String;
    .local v24, "codecs":Ljava/lang/String;
    invoke-virtual {v0, v15, v14, v12}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1912
    if-nez v11, :cond_2f

    .line 1913
    invoke-static {v15}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    goto :goto_11

    .line 1917
    :cond_2f
    nop

    .line 1918
    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v14, v26

    check-cast v14, [B

    invoke-static {v14, v15}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    goto :goto_11

    .line 1909
    .end local v15    # "mpeghCompatibleProfileLevelSet":[B
    .end local v24    # "codecs":Ljava/lang/String;
    .restart local v14    # "codecs":Ljava/lang/String;
    :cond_30
    move-object/from16 v24, v14

    .line 1921
    .end local v12    # "numCompatibleSets":I
    .end local v14    # "codecs":Ljava/lang/String;
    .restart local v24    # "codecs":Ljava/lang/String;
    :goto_11
    move/from16 v26, v9

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    const/16 v20, 0x1

    goto/16 :goto_18

    .end local v24    # "codecs":Ljava/lang/String;
    .restart local v14    # "codecs":Ljava/lang/String;
    :cond_31
    move-object/from16 v24, v14

    .end local v14    # "codecs":Ljava/lang/String;
    .restart local v24    # "codecs":Ljava/lang/String;
    const v12, 0x65736473

    if-eq v3, v12, :cond_3e

    if-eqz p6, :cond_32

    const v14, 0x77617665

    if-ne v3, v14, :cond_32

    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    goto/16 :goto_14

    .line 1949
    :cond_32
    const v12, 0x64616333

    if-ne v3, v12, :cond_33

    .line 1950
    add-int/lit8 v12, v2, 0x8

    invoke-virtual {v0, v12}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1951
    nop

    .line 1952
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12, v5, v6}, Landroidx/media3/extractor/Ac3Util;->parseAc3AnnexFFormat(Landroidx/media3/common/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format;

    move-result-object v12

    iput-object v12, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    goto/16 :goto_13

    .line 1953
    :cond_33
    const v12, 0x64656333

    if-ne v3, v12, :cond_34

    .line 1954
    add-int/lit8 v12, v2, 0x8

    invoke-virtual {v0, v12}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1955
    nop

    .line 1956
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12, v5, v6}, Landroidx/media3/extractor/Ac3Util;->parseEAc3AnnexFFormat(Landroidx/media3/common/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format;

    move-result-object v12

    iput-object v12, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    goto/16 :goto_13

    .line 1957
    :cond_34
    const v12, 0x64616334

    if-ne v3, v12, :cond_35

    .line 1958
    add-int/lit8 v12, v2, 0x8

    invoke-virtual {v0, v12}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1959
    nop

    .line 1960
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12, v5, v6}, Landroidx/media3/extractor/Ac4Util;->parseAc4AnnexEFormat(Landroidx/media3/common/util/ParsableByteArray;Ljava/lang/String;Ljava/lang/String;Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format;

    move-result-object v12

    iput-object v12, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    goto/16 :goto_13

    .line 1961
    :cond_35
    const v12, 0x646d6c70

    if-ne v3, v12, :cond_37

    .line 1962
    if-lez v9, :cond_36

    .line 1967
    move v10, v9

    .line 1971
    const/4 v12, 0x2

    move/from16 v26, v9

    move v13, v12

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    const/16 v20, 0x1

    .end local v13    # "channelCount":I
    .local v12, "channelCount":I
    goto/16 :goto_18

    .line 1963
    .end local v12    # "channelCount":I
    .restart local v13    # "channelCount":I
    :cond_36
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Invalid sample rate for Dolby TrueHD MLP stream: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x0

    invoke-static {v12, v14}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v12

    throw v12

    .line 1972
    :cond_37
    const/4 v14, 0x0

    const v12, 0x64647473

    if-eq v3, v12, :cond_3d

    const v12, 0x75647473

    if-ne v3, v12, :cond_38

    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    goto/16 :goto_12

    .line 1982
    :cond_38
    const v12, 0x644f7073

    if-ne v3, v12, :cond_39

    .line 1985
    add-int/lit8 v12, v1, -0x8

    .line 1986
    .local v12, "childAtomBodySize":I
    sget-object v15, Landroidx/media3/extractor/mp4/BoxParser;->opusMagic:[B

    sget-object v14, Landroidx/media3/extractor/mp4/BoxParser;->opusMagic:[B

    array-length v14, v14

    add-int/2addr v14, v12

    invoke-static {v15, v14}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v14

    .line 1987
    .local v14, "headerBytes":[B
    add-int/lit8 v15, v2, 0x8

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1988
    sget-object v15, Landroidx/media3/extractor/mp4/BoxParser;->opusMagic:[B

    array-length v15, v15

    invoke-virtual {v0, v14, v15, v12}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1989
    invoke-static {v14}, Landroidx/media3/extractor/OpusUtil;->buildInitializationData([B)Ljava/util/List;

    move-result-object v11

    .line 1990
    .end local v12    # "childAtomBodySize":I
    .end local v14    # "headerBytes":[B
    move/from16 v26, v9

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    const/16 v20, 0x1

    goto/16 :goto_18

    :cond_39
    const v12, 0x64664c61

    if-ne v3, v12, :cond_3a

    .line 1991
    add-int/lit8 v12, v1, -0xc

    .line 1992
    .restart local v12    # "childAtomBodySize":I
    add-int/lit8 v14, v12, 0x4

    new-array v14, v14, [B

    .line 1993
    .local v14, "initializationDataBytes":[B
    const/16 v15, 0x66

    const/16 v19, 0x0

    aput-byte v15, v14, v19

    .line 1994
    const/16 v15, 0x4c

    const/16 v20, 0x1

    aput-byte v15, v14, v20

    .line 1995
    const/16 v15, 0x61

    aput-byte v15, v14, v23

    .line 1996
    const/4 v15, 0x3

    const/16 v26, 0x43

    aput-byte v26, v14, v15

    .line 1997
    add-int/lit8 v15, v2, 0xc

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1998
    const/4 v15, 0x4

    invoke-virtual {v0, v14, v15, v12}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1999
    invoke-static {v14}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    .line 2000
    .end local v12    # "childAtomBodySize":I
    .end local v14    # "initializationDataBytes":[B
    move/from16 v26, v9

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    const/16 v20, 0x1

    goto/16 :goto_18

    :cond_3a
    const/4 v15, 0x4

    const v14, 0x616c6163

    if-ne v3, v14, :cond_3b

    .line 2001
    add-int/lit8 v12, v1, -0xc

    .line 2002
    .restart local v12    # "childAtomBodySize":I
    new-array v14, v12, [B

    .line 2003
    .restart local v14    # "initializationDataBytes":[B
    add-int/lit8 v15, v2, 0xc

    invoke-virtual {v0, v15}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2004
    const/4 v15, 0x0

    invoke-virtual {v0, v14, v15, v12}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 2007
    nop

    .line 2008
    invoke-static {v14}, Landroidx/media3/common/util/CodecSpecificDataUtil;->parseAlacAudioSpecificConfig([B)Landroid/util/Pair;

    move-result-object v15

    .line 2009
    .local v15, "audioSpecificConfig":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move/from16 v26, v9

    .end local v9    # "sampleRateMlp":I
    .local v26, "sampleRateMlp":I
    iget-object v9, v15, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 2010
    .end local v10    # "sampleRate":I
    .local v9, "sampleRate":I
    iget-object v10, v15, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 2011
    .end local v13    # "channelCount":I
    .local v10, "channelCount":I
    invoke-static {v14}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    .line 2012
    .end local v12    # "childAtomBodySize":I
    .end local v14    # "initializationDataBytes":[B
    .end local v15    # "audioSpecificConfig":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move v13, v10

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    const/16 v20, 0x1

    move v10, v9

    goto/16 :goto_18

    .end local v26    # "sampleRateMlp":I
    .local v9, "sampleRateMlp":I
    .local v10, "sampleRate":I
    .restart local v13    # "channelCount":I
    :cond_3b
    move/from16 v26, v9

    .end local v9    # "sampleRateMlp":I
    .restart local v26    # "sampleRateMlp":I
    const v9, 0x69616362

    if-ne v3, v9, :cond_3c

    .line 2013
    add-int/lit8 v9, v2, 0x8

    const/16 v20, 0x1

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v0, v9}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2015
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedLeb128ToInt()I

    move-result v9

    .line 2016
    .local v9, "configObusSize":I
    new-array v12, v9, [B

    .line 2017
    .local v12, "initializationDataBytes":[B
    const/4 v14, 0x0

    invoke-virtual {v0, v12, v14, v9}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 2018
    invoke-static {v12}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    move-object/from16 v15, v21

    move-object/from16 v14, v24

    goto/16 :goto_18

    .line 2012
    .end local v9    # "configObusSize":I
    .end local v12    # "initializationDataBytes":[B
    :cond_3c
    const/4 v14, 0x0

    const/16 v20, 0x1

    goto :goto_13

    .line 1972
    .end local v26    # "sampleRateMlp":I
    .local v9, "sampleRateMlp":I
    :cond_3d
    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    .line 1973
    .end local v9    # "sampleRateMlp":I
    .restart local v26    # "sampleRateMlp":I
    :goto_12
    new-instance v9, Landroidx/media3/common/Format$Builder;

    invoke-direct {v9}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 1975
    invoke-virtual {v9, v4}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1976
    invoke-virtual {v9, v8}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1977
    invoke-virtual {v9, v13}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1978
    invoke-virtual {v9, v10}, Landroidx/media3/common/Format$Builder;->setSampleRate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1979
    invoke-virtual {v9, v6}, Landroidx/media3/common/Format$Builder;->setDrmInitData(Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1980
    invoke-virtual {v9, v5}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v9

    .line 1981
    invoke-virtual {v9}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v9

    iput-object v9, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    .line 2020
    .end local v26    # "sampleRateMlp":I
    .restart local v9    # "sampleRateMlp":I
    :goto_13
    move-object/from16 v15, v21

    move-object/from16 v14, v24

    .end local v9    # "sampleRateMlp":I
    .restart local v26    # "sampleRateMlp":I
    goto :goto_18

    .line 1921
    .end local v26    # "sampleRateMlp":I
    .restart local v9    # "sampleRateMlp":I
    :cond_3e
    move/from16 v26, v9

    const/4 v14, 0x0

    const/16 v20, 0x1

    .line 1924
    .end local v9    # "sampleRateMlp":I
    .restart local v26    # "sampleRateMlp":I
    :goto_14
    if-ne v3, v12, :cond_3f

    .line 1925
    move v9, v2

    goto :goto_15

    .line 1926
    :cond_3f
    invoke-static {v0, v12, v2, v1}, Landroidx/media3/extractor/mp4/BoxParser;->findBoxPosition(Landroidx/media3/common/util/ParsableByteArray;III)I

    move-result v9

    :goto_15
    nop

    .line 1927
    .local v9, "esdsAtomPosition":I
    const/4 v12, -0x1

    if-eq v9, v12, :cond_43

    .line 1928
    invoke-static {v0, v9}, Landroidx/media3/extractor/mp4/BoxParser;->parseEsdsFromParent(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/extractor/mp4/BoxParser$EsdsData;

    move-result-object v15

    .line 1929
    .end local v21    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .local v15, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    invoke-static {v15}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$900(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)Ljava/lang/String;

    move-result-object v8

    .line 1930
    invoke-static {v15}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1000(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)[B

    move-result-object v19

    .line 1931
    .local v19, "initializationDataBytes":[B
    if-eqz v19, :cond_42

    .line 1932
    const-string v12, "audio/vorbis"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_40

    .line 1933
    nop

    .line 1934
    invoke-static/range {v19 .. v19}, Landroidx/media3/extractor/VorbisUtil;->parseVorbisCsdFromEsdsInitializationData([B)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    move-object/from16 v14, v24

    goto :goto_17

    .line 1936
    :cond_40
    const-string v12, "audio/mp4a-latm"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_41

    .line 1939
    nop

    .line 1940
    invoke-static/range {v19 .. v19}, Landroidx/media3/extractor/AacUtil;->parseAudioSpecificConfig([B)Landroidx/media3/extractor/AacUtil$Config;

    move-result-object v12

    .line 1941
    .local v12, "aacConfig":Landroidx/media3/extractor/AacUtil$Config;
    iget v10, v12, Landroidx/media3/extractor/AacUtil$Config;->sampleRateHz:I

    .line 1942
    iget v13, v12, Landroidx/media3/extractor/AacUtil$Config;->channelCount:I

    .line 1943
    iget-object v14, v12, Landroidx/media3/extractor/AacUtil$Config;->codecs:Ljava/lang/String;

    .end local v24    # "codecs":Ljava/lang/String;
    .local v14, "codecs":Ljava/lang/String;
    goto :goto_16

    .line 1936
    .end local v12    # "aacConfig":Landroidx/media3/extractor/AacUtil$Config;
    .end local v14    # "codecs":Ljava/lang/String;
    .restart local v24    # "codecs":Ljava/lang/String;
    :cond_41
    move-object/from16 v14, v24

    .line 1945
    .end local v24    # "codecs":Ljava/lang/String;
    .restart local v14    # "codecs":Ljava/lang/String;
    :goto_16
    invoke-static/range {v19 .. v19}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v11

    goto :goto_17

    .line 1931
    .end local v14    # "codecs":Ljava/lang/String;
    .restart local v24    # "codecs":Ljava/lang/String;
    :cond_42
    move-object/from16 v14, v24

    goto :goto_17

    .line 1927
    .end local v15    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .end local v19    # "initializationDataBytes":[B
    .restart local v21    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    :cond_43
    move-object/from16 v15, v21

    move-object/from16 v14, v24

    .line 1949
    .end local v9    # "esdsAtomPosition":I
    .end local v21    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .end local v24    # "codecs":Ljava/lang/String;
    .restart local v14    # "codecs":Ljava/lang/String;
    .restart local v15    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    :goto_17
    nop

    .line 2020
    :goto_18
    add-int/2addr v2, v1

    .line 2021
    .end local v1    # "childAtomSize":I
    .end local v3    # "childAtomType":I
    move/from16 v3, p3

    move/from16 v1, v16

    move/from16 v12, v25

    move/from16 v9, v26

    goto/16 :goto_d

    .line 2023
    .end local v25    # "pcmEncoding":I
    .end local v26    # "sampleRateMlp":I
    .local v9, "sampleRateMlp":I
    .local v12, "pcmEncoding":I
    :cond_44
    move/from16 v26, v9

    move/from16 v25, v12

    move-object/from16 v24, v14

    move-object/from16 v21, v15

    .end local v9    # "sampleRateMlp":I
    .end local v12    # "pcmEncoding":I
    .end local v14    # "codecs":Ljava/lang/String;
    .end local v15    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .restart local v21    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .restart local v24    # "codecs":Ljava/lang/String;
    .restart local v25    # "pcmEncoding":I
    .restart local v26    # "sampleRateMlp":I
    iget-object v1, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    if-nez v1, :cond_46

    if-eqz v8, :cond_46

    .line 2024
    new-instance v1, Landroidx/media3/common/Format$Builder;

    invoke-direct {v1}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 2026
    invoke-virtual {v1, v4}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2027
    invoke-virtual {v1, v8}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2028
    move-object/from16 v14, v24

    .end local v24    # "codecs":Ljava/lang/String;
    .restart local v14    # "codecs":Ljava/lang/String;
    invoke-virtual {v1, v14}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2029
    invoke-virtual {v1, v13}, Landroidx/media3/common/Format$Builder;->setChannelCount(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2030
    invoke-virtual {v1, v10}, Landroidx/media3/common/Format$Builder;->setSampleRate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2031
    move/from16 v12, v25

    .end local v25    # "pcmEncoding":I
    .restart local v12    # "pcmEncoding":I
    invoke-virtual {v1, v12}, Landroidx/media3/common/Format$Builder;->setPcmEncoding(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2032
    invoke-virtual {v1, v11}, Landroidx/media3/common/Format$Builder;->setInitializationData(Ljava/util/List;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2033
    invoke-virtual {v1, v6}, Landroidx/media3/common/Format$Builder;->setDrmInitData(Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2034
    invoke-virtual {v1, v5}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 2036
    .local v1, "formatBuilder":Landroidx/media3/common/Format$Builder;
    if-eqz v21, :cond_45

    .line 2037
    nop

    .line 2038
    invoke-static/range {v21 .. v21}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1200(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result v3

    invoke-virtual {v1, v3}, Landroidx/media3/common/Format$Builder;->setAverageBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v3

    .line 2039
    invoke-static/range {v21 .. v21}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1100(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result v9

    invoke-virtual {v3, v9}, Landroidx/media3/common/Format$Builder;->setPeakBitrate(I)Landroidx/media3/common/Format$Builder;

    .line 2042
    :cond_45
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v3

    iput-object v3, v7, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    goto :goto_19

    .line 2023
    .end local v1    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    .end local v12    # "pcmEncoding":I
    .end local v14    # "codecs":Ljava/lang/String;
    .restart local v24    # "codecs":Ljava/lang/String;
    .restart local v25    # "pcmEncoding":I
    :cond_46
    move-object/from16 v14, v24

    move/from16 v12, v25

    .line 2044
    .end local v24    # "codecs":Ljava/lang/String;
    .end local v25    # "pcmEncoding":I
    .restart local v12    # "pcmEncoding":I
    .restart local v14    # "codecs":Ljava/lang/String;
    :goto_19
    return-void
.end method

.method private static parseAv1c(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/common/ColorInfo;
    .locals 23
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 1547
    new-instance v0, Landroidx/media3/common/ColorInfo$Builder;

    invoke-direct {v0}, Landroidx/media3/common/ColorInfo$Builder;-><init>()V

    .line 1548
    .local v0, "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    new-instance v1, Landroidx/media3/common/util/ParsableBitArray;

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/media3/common/util/ParsableBitArray;-><init>([B)V

    .line 1549
    .local v1, "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    invoke-virtual/range {p0 .. p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v2

    const/16 v3, 0x8

    mul-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableBitArray;->setPosition(I)V

    .line 1553
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBytes(I)V

    .line 1554
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v5

    .line 1555
    .local v5, "seqProfile":I
    const/4 v6, 0x6

    invoke-virtual {v1, v6}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1556
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v6

    .line 1557
    .local v6, "highBitdepth":Z
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v7

    .line 1558
    .local v7, "twelveBit":Z
    const/16 v8, 0xc

    const/16 v9, 0xa

    const/4 v10, 0x2

    if-ne v5, v10, :cond_2

    if-eqz v6, :cond_2

    .line 1559
    if-eqz v7, :cond_0

    move v11, v8

    goto :goto_0

    :cond_0
    move v11, v9

    :goto_0
    invoke-virtual {v0, v11}, Landroidx/media3/common/ColorInfo$Builder;->setLumaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    .line 1560
    if-eqz v7, :cond_1

    move v9, v8

    :cond_1
    invoke-virtual {v0, v9}, Landroidx/media3/common/ColorInfo$Builder;->setChromaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    goto :goto_3

    .line 1561
    :cond_2
    if-gt v5, v10, :cond_5

    .line 1562
    if-eqz v6, :cond_3

    move v11, v9

    goto :goto_1

    :cond_3
    move v11, v3

    :goto_1
    invoke-virtual {v0, v11}, Landroidx/media3/common/ColorInfo$Builder;->setLumaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    .line 1563
    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    move v9, v3

    :goto_2
    invoke-virtual {v0, v9}, Landroidx/media3/common/ColorInfo$Builder;->setChromaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    .line 1567
    :cond_5
    :goto_3
    const/16 v9, 0xd

    invoke-virtual {v1, v9}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1570
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 1571
    const/4 v11, 0x4

    invoke-virtual {v1, v11}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v12

    .line 1572
    .local v12, "obuType":I
    const-string v13, "BoxParsers"

    if-eq v12, v2, :cond_6

    .line 1573
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unsupported obu_type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1574
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1576
    :cond_6
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v14

    if-eqz v14, :cond_7

    .line 1577
    const-string v2, "Unsupported obu_extension_flag"

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1578
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1580
    :cond_7
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v14

    .line 1581
    .local v14, "obuHasSizeField":Z
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 1583
    if-eqz v14, :cond_8

    invoke-virtual {v1, v3}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v15

    const/16 v9, 0x7f

    if-le v15, v9, :cond_8

    .line 1584
    const-string v2, "Excessive obu_size"

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1585
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1588
    :cond_8
    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v9

    .line 1589
    .local v9, "obuSeqHeaderSeqProfile":I
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 1590
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v15

    if-eqz v15, :cond_9

    .line 1591
    const-string v2, "Unsupported reduced_still_picture_header"

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1592
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1594
    :cond_9
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v15

    if-eqz v15, :cond_a

    .line 1595
    const-string v2, "Unsupported timing_info_present_flag"

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1596
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1598
    :cond_a
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v15

    if-eqz v15, :cond_b

    .line 1599
    const-string v2, "Unsupported initial_display_delay_present_flag"

    invoke-static {v13, v2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1600
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v2

    return-object v2

    .line 1602
    :cond_b
    const/4 v13, 0x5

    invoke-virtual {v1, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v15

    .line 1603
    .local v15, "operatingPointsCountMinus1":I
    const/16 v17, 0x0

    move/from16 v3, v17

    .local v3, "i":I
    :goto_4
    const/4 v4, 0x7

    if-gt v3, v15, :cond_d

    .line 1604
    invoke-virtual {v1, v8}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1605
    invoke-virtual {v1, v13}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 1606
    .local v8, "seqLevelIdx":I
    if-le v8, v4, :cond_c

    .line 1607
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 1603
    .end local v8    # "seqLevelIdx":I
    :cond_c
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x3

    const/16 v8, 0xc

    goto :goto_4

    .line 1610
    .end local v3    # "i":I
    :cond_d
    invoke-virtual {v1, v11}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 1611
    .local v3, "frameWidthBitsMinus1":I
    invoke-virtual {v1, v11}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v8

    .line 1612
    .local v8, "frameHeightBitsMinus1":I
    add-int/lit8 v11, v3, 0x1

    invoke-virtual {v1, v11}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1613
    add-int/lit8 v11, v8, 0x1

    invoke-virtual {v1, v11}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1614
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_e

    .line 1615
    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1617
    :cond_e
    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1618
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v4

    .line 1619
    .local v4, "enableOrderHint":Z
    if-eqz v4, :cond_f

    .line 1620
    invoke-virtual {v1, v10}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1623
    :cond_f
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v11

    if-eqz v11, :cond_10

    .line 1624
    move v11, v10

    goto :goto_5

    .line 1625
    :cond_10
    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v11

    :goto_5
    nop

    .line 1626
    .local v11, "seqForceScreenContentTools":I
    if-lez v11, :cond_11

    .line 1627
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v13

    if-nez v13, :cond_11

    .line 1628
    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1631
    :cond_11
    if-eqz v4, :cond_12

    .line 1632
    const/4 v13, 0x3

    invoke-virtual {v1, v13}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    goto :goto_6

    .line 1631
    :cond_12
    const/4 v13, 0x3

    .line 1634
    :goto_6
    invoke-virtual {v1, v13}, Landroidx/media3/common/util/ParsableBitArray;->skipBits(I)V

    .line 1636
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v13

    .line 1637
    .local v13, "colorConfigHighBitdepth":Z
    if-ne v9, v10, :cond_13

    if-eqz v13, :cond_13

    .line 1638
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->skipBit()V

    .line 1641
    :cond_13
    if-eq v9, v2, :cond_14

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v17

    if-eqz v17, :cond_14

    move/from16 v17, v2

    goto :goto_7

    :cond_14
    const/16 v17, 0x0

    .line 1643
    .local v17, "monochrome":Z
    :goto_7
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableBitArray;->readBit()Z

    move-result v19

    if-eqz v19, :cond_18

    .line 1644
    const/16 v10, 0x8

    invoke-virtual {v1, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v2

    .line 1645
    .local v2, "colorPrimaries":I
    move/from16 v20, v3

    .end local v3    # "frameWidthBitsMinus1":I
    .local v20, "frameWidthBitsMinus1":I
    invoke-virtual {v1, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v3

    .line 1646
    .local v3, "transferCharacteristics":I
    invoke-virtual {v1, v10}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v10

    .line 1648
    .local v10, "matrixCoefficients":I
    if-nez v17, :cond_15

    move/from16 v21, v4

    const/4 v4, 0x1

    .end local v4    # "enableOrderHint":Z
    .local v21, "enableOrderHint":Z
    if-ne v2, v4, :cond_16

    const/16 v4, 0xd

    if-ne v3, v4, :cond_16

    if-nez v10, :cond_16

    .line 1652
    const/4 v4, 0x1

    const/16 v16, 0x1

    goto :goto_8

    .line 1648
    .end local v21    # "enableOrderHint":Z
    .restart local v4    # "enableOrderHint":Z
    :cond_15
    move/from16 v21, v4

    .line 1653
    .end local v4    # "enableOrderHint":Z
    .restart local v21    # "enableOrderHint":Z
    :cond_16
    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroidx/media3/common/util/ParsableBitArray;->readBits(I)I

    move-result v16

    :goto_8
    move/from16 v18, v16

    .line 1654
    .local v18, "colorRange":I
    nop

    .line 1655
    invoke-static {v2}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroidx/media3/common/ColorInfo$Builder;->setColorSpace(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v4

    .line 1656
    move-object/from16 v22, v0

    move-object/from16 v16, v1

    move/from16 v0, v18

    const/4 v1, 0x1

    .end local v1    # "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .end local v18    # "colorRange":I
    .local v0, "colorRange":I
    .local v16, "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .local v22, "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    if-ne v0, v1, :cond_17

    goto :goto_9

    :cond_17
    const/4 v1, 0x2

    :goto_9
    invoke-virtual {v4, v1}, Landroidx/media3/common/ColorInfo$Builder;->setColorRange(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v1

    .line 1658
    invoke-static {v3}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v4

    .line 1657
    invoke-virtual {v1, v4}, Landroidx/media3/common/ColorInfo$Builder;->setColorTransfer(I)Landroidx/media3/common/ColorInfo$Builder;

    goto :goto_a

    .line 1643
    .end local v2    # "colorPrimaries":I
    .end local v10    # "matrixCoefficients":I
    .end local v16    # "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .end local v20    # "frameWidthBitsMinus1":I
    .end local v21    # "enableOrderHint":Z
    .end local v22    # "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    .local v0, "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    .restart local v1    # "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .local v3, "frameWidthBitsMinus1":I
    .restart local v4    # "enableOrderHint":Z
    :cond_18
    move-object/from16 v22, v0

    move-object/from16 v16, v1

    move/from16 v20, v3

    move/from16 v21, v4

    .line 1660
    .end local v0    # "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    .end local v1    # "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .end local v3    # "frameWidthBitsMinus1":I
    .end local v4    # "enableOrderHint":Z
    .restart local v16    # "bitArray":Landroidx/media3/common/util/ParsableBitArray;
    .restart local v20    # "frameWidthBitsMinus1":I
    .restart local v21    # "enableOrderHint":Z
    .restart local v22    # "colorInfo":Landroidx/media3/common/ColorInfo$Builder;
    :goto_a
    invoke-virtual/range {v22 .. v22}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v0

    return-object v0
.end method

.method static parseCommonEncryptionSinfFromParent(Landroidx/media3/common/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 9
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroidx/media3/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 2208
    add-int/lit8 v0, p1, 0x8

    .line 2209
    .local v0, "childPosition":I
    const/4 v1, -0x1

    .line 2210
    .local v1, "schemeInformationBoxPosition":I
    const/4 v2, 0x0

    .line 2211
    .local v2, "schemeInformationBoxSize":I
    const/4 v3, 0x0

    .line 2212
    .local v3, "schemeType":Ljava/lang/String;
    const/4 v4, 0x0

    .line 2213
    .local v4, "dataFormat":Ljava/lang/Integer;
    :goto_0
    sub-int v5, v0, p1

    if-ge v5, p2, :cond_3

    .line 2214
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2215
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 2216
    .local v5, "childAtomSize":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 2217
    .local v6, "childAtomType":I
    const v7, 0x66726d61

    if-ne v6, v7, :cond_0

    .line 2218
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1

    .line 2219
    :cond_0
    const v7, 0x7363686d

    if-ne v6, v7, :cond_1

    .line 2220
    const/4 v7, 0x4

    invoke-virtual {p0, v7}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2222
    invoke-virtual {p0, v7}, Landroidx/media3/common/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 2223
    :cond_1
    const v7, 0x73636869

    if-ne v6, v7, :cond_2

    .line 2224
    move v1, v0

    .line 2225
    move v2, v5

    .line 2227
    :cond_2
    :goto_1
    add-int/2addr v0, v5

    .line 2228
    .end local v5    # "childAtomSize":I
    .end local v6    # "childAtomType":I
    goto :goto_0

    .line 2230
    :cond_3
    const-string v5, "cenc"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 2231
    const-string v5, "cbc1"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 2232
    const-string v5, "cens"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 2233
    const-string v5, "cbcs"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    .line 2244
    :cond_4
    const/4 v5, 0x0

    return-object v5

    .line 2234
    :cond_5
    :goto_2
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    move v7, v5

    goto :goto_3

    :cond_6
    move v7, v6

    :goto_3
    const-string v8, "frma atom is mandatory"

    invoke-static {v7, v8}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2235
    const/4 v7, -0x1

    if-eq v1, v7, :cond_7

    move v7, v5

    goto :goto_4

    :cond_7
    move v7, v6

    :goto_4
    const-string/jumbo v8, "schi atom is mandatory"

    invoke-static {v7, v8}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2238
    nop

    .line 2239
    invoke-static {p0, v1, v2, v3}, Landroidx/media3/extractor/mp4/BoxParser;->parseSchiFromParent(Landroidx/media3/common/util/ParsableByteArray;IILjava/lang/String;)Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move-result-object v7

    .line 2241
    .local v7, "encryptionBox":Landroidx/media3/extractor/mp4/TrackEncryptionBox;
    if-eqz v7, :cond_8

    goto :goto_5

    :cond_8
    move v5, v6

    :goto_5
    const-string/jumbo v6, "tenc atom is mandatory"

    invoke-static {v5, v6}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2242
    invoke-static {v7}, Landroidx/media3/common/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    return-object v5
.end method

.method private static parseEdts(Landroidx/media3/container/Mp4Box$ContainerBox;)Landroid/util/Pair;
    .locals 11
    .param p0, "edtsAtom"    # Landroidx/media3/container/Mp4Box$ContainerBox;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/container/Mp4Box$ContainerBox;",
            ")",
            "Landroid/util/Pair<",
            "[J[J>;"
        }
    .end annotation

    .line 1691
    const v0, 0x656c7374

    invoke-virtual {p0, v0}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v0

    .line 1692
    .local v0, "elstAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-nez v0, :cond_0

    .line 1693
    const/4 v1, 0x0

    return-object v1

    .line 1695
    :cond_0
    iget-object v1, v0, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 1696
    .local v1, "elstData":Landroidx/media3/common/util/ParsableByteArray;
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1697
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1698
    .local v2, "fullAtom":I
    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser;->parseFullBoxVersion(I)I

    move-result v3

    .line 1699
    .local v3, "version":I
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v4

    .line 1700
    .local v4, "entryCount":I
    new-array v5, v4, [J

    .line 1701
    .local v5, "editListDurations":[J
    new-array v6, v4, [J

    .line 1702
    .local v6, "editListMediaTimes":[J
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v4, :cond_4

    .line 1703
    nop

    .line 1704
    const/4 v8, 0x1

    if-ne v3, v8, :cond_1

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v9

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v9

    :goto_1
    aput-wide v9, v5, v7

    .line 1705
    if-ne v3, v8, :cond_2

    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readLong()J

    move-result-wide v9

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v9

    int-to-long v9, v9

    :goto_2
    aput-wide v9, v6, v7

    .line 1706
    invoke-virtual {v1}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v9

    .line 1707
    .local v9, "mediaRateInteger":I
    if-ne v9, v8, :cond_3

    .line 1711
    const/4 v8, 0x2

    invoke-virtual {v1, v8}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1702
    .end local v9    # "mediaRateInteger":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1709
    .restart local v9    # "mediaRateInteger":I
    :cond_3
    new-instance v8, Ljava/lang/IllegalArgumentException;

    const-string v10, "Unsupported media rate."

    invoke-direct {v8, v10}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1713
    .end local v7    # "i":I
    .end local v9    # "mediaRateInteger":I
    :cond_4
    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    return-object v7
.end method

.method private static parseEsdsFromParent(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .locals 18
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I

    .line 2078
    move-object/from16 v0, p0

    add-int/lit8 v1, p1, 0x8

    const/4 v2, 0x4

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2080
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2081
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseExpandableClassSize(Landroidx/media3/common/util/ParsableByteArray;)I

    .line 2082
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2084
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v4

    .line 2085
    .local v4, "flags":I
    and-int/lit16 v5, v4, 0x80

    if-eqz v5, :cond_0

    .line 2086
    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2088
    :cond_0
    and-int/lit8 v5, v4, 0x40

    if-eqz v5, :cond_1

    .line 2089
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    invoke-virtual {v0, v5}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2091
    :cond_1
    and-int/lit8 v5, v4, 0x20

    if-eqz v5, :cond_2

    .line 2092
    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2096
    :cond_2
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2097
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseExpandableClassSize(Landroidx/media3/common/util/ParsableByteArray;)I

    .line 2100
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 2101
    .local v3, "objectTypeIndication":I
    invoke-static {v3}, Landroidx/media3/common/MimeTypes;->getMimeTypeFromMp4ObjectType(I)Ljava/lang/String;

    move-result-object v6

    .line 2102
    .local v6, "mimeType":Ljava/lang/String;
    const-string v5, "audio/mpeg"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 2103
    const-string v5, "audio/vnd.dts"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 2104
    const-string v5, "audio/vnd.dts.hd"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    .line 2112
    :cond_3
    invoke-virtual {v0, v2}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2113
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v12

    .line 2114
    .local v12, "peakBitrate":J
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v14

    .line 2117
    .local v14, "bitrate":J
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2118
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseExpandableClassSize(Landroidx/media3/common/util/ParsableByteArray;)I

    move-result v1

    .line 2119
    .local v1, "initializationDataSize":I
    new-array v7, v1, [B

    .line 2120
    .local v7, "initializationData":[B
    const/4 v2, 0x0

    invoke-virtual {v0, v7, v2, v1}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 2123
    new-instance v5, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;

    .line 2126
    const-wide/16 v8, 0x0

    cmp-long v2, v14, v8

    const-wide/16 v10, -0x1

    move-wide/from16 v16, v8

    if-lez v2, :cond_4

    move-wide v8, v14

    goto :goto_0

    :cond_4
    move-wide v8, v10

    .line 2127
    :goto_0
    cmp-long v2, v12, v16

    if-lez v2, :cond_5

    move-wide v10, v12

    :cond_5
    invoke-direct/range {v5 .. v11}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;-><init>(Ljava/lang/String;[BJJ)V

    .line 2123
    return-object v5

    .line 2105
    .end local v1    # "initializationDataSize":I
    .end local v7    # "initializationData":[B
    .end local v12    # "peakBitrate":J
    .end local v14    # "bitrate":J
    :cond_6
    :goto_1
    new-instance v5, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;

    const-wide/16 v8, -0x1

    const-wide/16 v10, -0x1

    const/4 v7, 0x0

    invoke-direct/range {v5 .. v11}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;-><init>(Ljava/lang/String;[BJJ)V

    return-object v5
.end method

.method private static parseExpandableClassSize(Landroidx/media3/common/util/ParsableByteArray;)I
    .locals 4
    .param p0, "data"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 2311
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 2312
    .local v0, "currentByte":I
    and-int/lit8 v1, v0, 0x7f

    .line 2313
    .local v1, "size":I
    :goto_0
    and-int/lit16 v2, v0, 0x80

    const/16 v3, 0x80

    if-ne v2, v3, :cond_0

    .line 2314
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v0

    .line 2315
    shl-int/lit8 v2, v1, 0x7

    and-int/lit8 v3, v0, 0x7f

    or-int v1, v2, v3

    goto :goto_0

    .line 2317
    :cond_0
    return v1
.end method

.method public static parseFullBoxFlags(I)I
    .locals 1
    .param p0, "fullBoxInt"    # I

    .line 117
    const v0, 0xffffff

    and-int/2addr v0, p0

    return v0
.end method

.method public static parseFullBoxVersion(I)I
    .locals 1
    .param p0, "fullBoxInt"    # I

    .line 112
    shr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method private static parseHdlr(Landroidx/media3/common/util/ParsableByteArray;)I
    .locals 1
    .param p0, "hdlr"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 930
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 931
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    return v0
.end method

.method private static parseIlst(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/common/Metadata;
    .locals 2
    .param p0, "ilst"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "limit"    # I

    .line 831
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 832
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 833
    .local v0, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/Metadata$Entry;>;"
    :goto_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v1

    if-ge v1, p1, :cond_1

    .line 834
    invoke-static {p0}, Landroidx/media3/extractor/mp4/MetadataUtil;->parseIlstElement(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/common/Metadata$Entry;

    move-result-object v1

    .line 835
    .local v1, "entry":Landroidx/media3/common/Metadata$Entry;
    if-eqz v1, :cond_0

    .line 836
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 838
    .end local v1    # "entry":Landroidx/media3/common/Metadata$Entry;
    :cond_0
    goto :goto_0

    .line 839
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    new-instance v1, Landroidx/media3/common/Metadata;

    invoke-direct {v1, v0}, Landroidx/media3/common/Metadata;-><init>(Ljava/util/List;)V

    :goto_1
    return-object v1
.end method

.method private static parseMdhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/mp4/BoxParser$MdhdData;
    .locals 15
    .param p0, "mdhd"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 956
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 957
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 958
    .local v1, "fullAtom":I
    invoke-static {v1}, Landroidx/media3/extractor/mp4/BoxParser;->parseFullBoxVersion(I)I

    move-result v2

    .line 959
    .local v2, "version":I
    if-nez v2, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    const/16 v3, 0x10

    :goto_0
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 960
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v5

    .line 961
    .local v5, "timescale":J
    const/4 v3, 0x1

    .line 962
    .local v3, "mediaDurationUnknown":Z
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v10

    .line 963
    .local v10, "mediaDurationPosition":I
    if-nez v2, :cond_1

    const/4 v0, 0x4

    .line 964
    .local v0, "mediaDurationByteCount":I
    :cond_1
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v0, :cond_3

    .line 965
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v7

    add-int v8, v10, v4

    aget-byte v7, v7, v8

    const/4 v8, -0x1

    if-eq v7, v8, :cond_2

    .line 966
    const/4 v3, 0x0

    .line 967
    goto :goto_2

    .line 964
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 971
    .end local v4    # "i":I
    :cond_3
    :goto_2
    if-eqz v3, :cond_4

    .line 972
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 973
    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v13, v7

    move-wide v8, v5

    move-wide v6, v13

    .local v7, "mediaDurationUs":J
    goto :goto_4

    .line 975
    .end local v7    # "mediaDurationUs":J
    :cond_4
    if-nez v2, :cond_5

    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v7

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v7

    .line 976
    .local v7, "mediaDuration":J
    :goto_3
    const-wide/16 v11, 0x0

    cmp-long v4, v7, v11

    if-nez v4, :cond_6

    .line 979
    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v8, v5

    move-wide v6, v11

    .local v11, "mediaDurationUs":J
    goto :goto_4

    .line 981
    .end local v11    # "mediaDurationUs":J
    :cond_6
    move-wide v13, v7

    move-wide v8, v5

    move-wide v4, v13

    .end local v5    # "timescale":J
    .end local v7    # "mediaDuration":J
    .local v4, "mediaDuration":J
    .local v8, "timescale":J
    const-wide/32 v6, 0xf4240

    invoke-static/range {v4 .. v9}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v6

    .line 984
    .end local v4    # "mediaDuration":J
    .local v6, "mediaDurationUs":J
    :goto_4
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v11

    .line 985
    .local v11, "languageCode":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v11, 0xa

    and-int/lit8 v5, v5, 0x1f

    add-int/lit8 v5, v5, 0x60

    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-int/lit8 v5, v11, 0x5

    and-int/lit8 v5, v5, 0x1f

    add-int/lit8 v5, v5, 0x60

    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v5, v11, 0x1f

    add-int/lit8 v5, v5, 0x60

    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 990
    .local v4, "language":Ljava/lang/String;
    move-wide v13, v8

    move-wide v7, v6

    move-wide v5, v13

    move-object v9, v4

    .end local v4    # "language":Ljava/lang/String;
    .end local v6    # "mediaDurationUs":J
    .end local v8    # "timescale":J
    .restart local v5    # "timescale":J
    .local v7, "mediaDurationUs":J
    .local v9, "language":Ljava/lang/String;
    new-instance v4, Landroidx/media3/extractor/mp4/BoxParser$MdhdData;

    invoke-direct/range {v4 .. v9}, Landroidx/media3/extractor/mp4/BoxParser$MdhdData;-><init>(JJLjava/lang/String;)V

    move-object v5, v4

    move-wide v6, v7

    move-object v4, v9

    move-wide v8, v13

    .end local v5    # "timescale":J
    .end local v7    # "mediaDurationUs":J
    .end local v9    # "language":Ljava/lang/String;
    .restart local v4    # "language":Ljava/lang/String;
    .restart local v6    # "mediaDurationUs":J
    .restart local v8    # "timescale":J
    return-object v5
.end method

.method public static parseMdtaFromMeta(Landroidx/media3/container/Mp4Box$ContainerBox;)Landroidx/media3/common/Metadata;
    .locals 15
    .param p0, "meta"    # Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 237
    const v0, 0x68646c72    # 4.3148E24f

    invoke-virtual {p0, v0}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v0

    .line 238
    .local v0, "hdlrAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    const v1, 0x6b657973

    invoke-virtual {p0, v1}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v1

    .line 239
    .local v1, "keysAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    const v2, 0x696c7374

    invoke-virtual {p0, v2}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v2

    .line 240
    .local v2, "ilstAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    const/4 v3, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    iget-object v4, v0, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 243
    invoke-static {v4}, Landroidx/media3/extractor/mp4/BoxParser;->parseHdlr(Landroidx/media3/common/util/ParsableByteArray;)I

    move-result v4

    const v5, 0x6d647461

    if-eq v4, v5, :cond_0

    goto/16 :goto_4

    .line 249
    :cond_0
    iget-object v4, v1, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 250
    .local v4, "keys":Landroidx/media3/common/util/ParsableByteArray;
    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 251
    invoke-virtual {v4}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 252
    .local v5, "entryCount":I
    new-array v6, v5, [Ljava/lang/String;

    .line 253
    .local v6, "keyNames":[Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-ge v7, v5, :cond_1

    .line 254
    invoke-virtual {v4}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v8

    .line 255
    .local v8, "entrySize":I
    const/4 v9, 0x4

    invoke-virtual {v4, v9}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 256
    add-int/lit8 v9, v8, -0x8

    .line 257
    .local v9, "keySize":I
    invoke-virtual {v4, v9}, Landroidx/media3/common/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v6, v7

    .line 253
    .end local v8    # "entrySize":I
    .end local v9    # "keySize":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 261
    .end local v7    # "i":I
    :cond_1
    iget-object v7, v2, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 262
    .local v7, "ilst":Landroidx/media3/common/util/ParsableByteArray;
    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 263
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 264
    .local v9, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/Metadata$Entry;>;"
    :goto_1
    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v10

    if-le v10, v8, :cond_4

    .line 265
    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v10

    .line 266
    .local v10, "atomPosition":I
    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 267
    .local v11, "atomSize":I
    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    .line 268
    .local v12, "keyIndex":I
    if-ltz v12, :cond_3

    array-length v13, v6

    if-ge v12, v13, :cond_3

    .line 269
    aget-object v13, v6, v12

    .line 271
    .local v13, "key":Ljava/lang/String;
    add-int v14, v10, v11

    .line 272
    invoke-static {v7, v14, v13}, Landroidx/media3/extractor/mp4/MetadataUtil;->parseMdtaMetadataEntryFromIlst(Landroidx/media3/common/util/ParsableByteArray;ILjava/lang/String;)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v14

    .line 273
    .local v14, "entry":Landroidx/media3/common/Metadata$Entry;
    if-eqz v14, :cond_2

    .line 274
    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    .end local v13    # "key":Ljava/lang/String;
    .end local v14    # "entry":Landroidx/media3/common/Metadata$Entry;
    :cond_2
    goto :goto_2

    .line 277
    :cond_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Skipped metadata with unknown key index: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "BoxParsers"

    invoke-static {v14, v13}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    :goto_2
    add-int v13, v10, v11

    invoke-virtual {v7, v13}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 280
    .end local v10    # "atomPosition":I
    .end local v11    # "atomSize":I
    .end local v12    # "keyIndex":I
    goto :goto_1

    .line 281
    :cond_4
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    new-instance v3, Landroidx/media3/common/Metadata;

    invoke-direct {v3, v9}, Landroidx/media3/common/Metadata;-><init>(Ljava/util/List;)V

    :goto_3
    return-object v3

    .line 245
    .end local v4    # "keys":Landroidx/media3/common/util/ParsableByteArray;
    .end local v5    # "entryCount":I
    .end local v6    # "keyNames":[Ljava/lang/String;
    .end local v7    # "ilst":Landroidx/media3/common/util/ParsableByteArray;
    .end local v9    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroidx/media3/common/Metadata$Entry;>;"
    :cond_6
    :goto_4
    return-object v3
.end method

.method private static parseMetaDataSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIILandroidx/media3/extractor/mp4/BoxParser$StsdData;)V
    .locals 2
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "trackId"    # I
    .param p4, "out"    # Landroidx/media3/extractor/mp4/BoxParser$StsdData;

    .line 1672
    add-int/lit8 v0, p2, 0x8

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1673
    const v0, 0x6d657474

    if-ne p1, v0, :cond_0

    .line 1674
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    .line 1675
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readNullTerminatedString()Ljava/lang/String;

    move-result-object v0

    .line 1676
    .local v0, "mimeType":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 1677
    new-instance v1, Landroidx/media3/common/Format$Builder;

    invoke-direct {v1}, Landroidx/media3/common/Format$Builder;-><init>()V

    invoke-virtual {v1, p3}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v1

    iput-object v1, p4, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    .line 1680
    .end local v0    # "mimeType":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public static parseMvhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/container/Mp4TimestampData;
    .locals 13
    .param p0, "mvhd"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 212
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 213
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v0

    .line 214
    .local v0, "fullAtom":I
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseFullBoxVersion(I)I

    move-result v1

    .line 217
    .local v1, "version":I
    if-nez v1, :cond_0

    .line 218
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v2

    .line 219
    .local v2, "creationTimestampSeconds":J
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v4

    move-wide v7, v2

    move-wide v9, v4

    .local v4, "modificationTimestampSeconds":J
    goto :goto_0

    .line 221
    .end local v2    # "creationTimestampSeconds":J
    .end local v4    # "modificationTimestampSeconds":J
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readLong()J

    move-result-wide v2

    .line 222
    .restart local v2    # "creationTimestampSeconds":J
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readLong()J

    move-result-wide v4

    move-wide v7, v2

    move-wide v9, v4

    .line 225
    .end local v2    # "creationTimestampSeconds":J
    .local v7, "creationTimestampSeconds":J
    .local v9, "modificationTimestampSeconds":J
    :goto_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v11

    .line 226
    .local v11, "timescale":J
    new-instance v6, Landroidx/media3/container/Mp4TimestampData;

    invoke-direct/range {v6 .. v12}, Landroidx/media3/container/Mp4TimestampData;-><init>(JJJ)V

    return-object v6
.end method

.method private static parsePaspFromParent(Landroidx/media3/common/util/ParsableByteArray;I)F
    .locals 4
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I

    .line 1717
    add-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1718
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    .line 1719
    .local v0, "hSpacing":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    .line 1720
    .local v1, "vSpacing":I
    int-to-float v2, v0

    int-to-float v3, v1

    div-float/2addr v2, v3

    return v2
.end method

.method private static parseProjFromParent(Landroidx/media3/common/util/ParsableByteArray;II)[B
    .locals 5
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I

    .line 2296
    add-int/lit8 v0, p1, 0x8

    .line 2297
    .local v0, "childPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_1

    .line 2298
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2299
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 2300
    .local v1, "childAtomSize":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 2301
    .local v2, "childAtomType":I
    const v3, 0x70726f6a

    if-ne v2, v3, :cond_0

    .line 2302
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v3

    add-int v4, v0, v1

    invoke-static {v3, v0, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    return-object v3

    .line 2304
    :cond_0
    add-int/2addr v0, v1

    .line 2305
    .end local v1    # "childAtomSize":I
    .end local v2    # "childAtomType":I
    goto :goto_0

    .line 2306
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseSampleEntryEncryptionData(Landroidx/media3/common/util/ParsableByteArray;II)Landroid/util/Pair;
    .locals 4
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/util/ParsableByteArray;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Landroidx/media3/extractor/mp4/TrackEncryptionBox;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 2186
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 2187
    .local v0, "childPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_2

    .line 2188
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2189
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 2190
    .local v1, "childAtomSize":I
    if-lez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    const-string v3, "childAtomSize must be positive"

    invoke-static {v2, v3}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2191
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 2192
    .local v2, "childAtomType":I
    const v3, 0x73696e66

    if-ne v2, v3, :cond_1

    .line 2194
    nop

    .line 2195
    invoke-static {p0, v0, v1}, Landroidx/media3/extractor/mp4/BoxParser;->parseCommonEncryptionSinfFromParent(Landroidx/media3/common/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v3

    .line 2196
    .local v3, "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v3, :cond_1

    .line 2197
    return-object v3

    .line 2200
    .end local v3    # "result":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    :cond_1
    add-int/2addr v0, v1

    .line 2201
    .end local v1    # "childAtomSize":I
    .end local v2    # "childAtomType":I
    goto :goto_0

    .line 2202
    :cond_2
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseSchiFromParent(Landroidx/media3/common/util/ParsableByteArray;IILjava/lang/String;)Landroidx/media3/extractor/mp4/TrackEncryptionBox;
    .locals 19
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .param p3, "schemeType"    # Ljava/lang/String;

    .line 2251
    move-object/from16 v0, p0

    add-int/lit8 v1, p1, 0x8

    .line 2252
    .local v1, "childPosition":I
    :goto_0
    sub-int v2, v1, p1

    move/from16 v3, p2

    if-ge v2, v3, :cond_4

    .line 2253
    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2254
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 2255
    .local v2, "childAtomSize":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 2256
    .local v4, "childAtomType":I
    const v5, 0x74656e63

    if-ne v4, v5, :cond_3

    .line 2257
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 2258
    .local v5, "fullAtom":I
    invoke-static {v5}, Landroidx/media3/extractor/mp4/BoxParser;->parseFullBoxVersion(I)I

    move-result v6

    .line 2259
    .local v6, "version":I
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2260
    const/4 v8, 0x0

    .line 2261
    .local v8, "defaultCryptByteBlock":I
    const/4 v9, 0x0

    .line 2262
    .local v9, "defaultSkipByteBlock":I
    if-nez v6, :cond_0

    .line 2263
    invoke-virtual {v0, v7}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    move/from16 v16, v8

    move/from16 v17, v9

    goto :goto_1

    .line 2265
    :cond_0
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v10

    .line 2266
    .local v10, "patternByte":I
    and-int/lit16 v11, v10, 0xf0

    shr-int/lit8 v8, v11, 0x4

    .line 2267
    and-int/lit8 v9, v10, 0xf

    move/from16 v16, v8

    move/from16 v17, v9

    .line 2269
    .end local v8    # "defaultCryptByteBlock":I
    .end local v9    # "defaultSkipByteBlock":I
    .end local v10    # "patternByte":I
    .local v16, "defaultCryptByteBlock":I
    .local v17, "defaultSkipByteBlock":I
    :goto_1
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    const/4 v9, 0x0

    if-ne v8, v7, :cond_1

    move v12, v7

    goto :goto_2

    :cond_1
    move v12, v9

    .line 2270
    .local v12, "defaultIsProtected":Z
    :goto_2
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v14

    .line 2271
    .local v14, "defaultPerSampleIvSize":I
    const/16 v7, 0x10

    new-array v15, v7, [B

    .line 2272
    .local v15, "defaultKeyId":[B
    array-length v7, v15

    invoke-virtual {v0, v15, v9, v7}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 2273
    const/4 v7, 0x0

    .line 2274
    .local v7, "constantIv":[B
    if-eqz v12, :cond_2

    if-nez v14, :cond_2

    .line 2275
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v8

    .line 2276
    .local v8, "constantIvSize":I
    new-array v7, v8, [B

    .line 2277
    invoke-virtual {v0, v7, v9, v8}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    move-object/from16 v18, v7

    goto :goto_3

    .line 2279
    .end local v8    # "constantIvSize":I
    :cond_2
    move-object/from16 v18, v7

    .end local v7    # "constantIv":[B
    .local v18, "constantIv":[B
    :goto_3
    new-instance v11, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move-object/from16 v13, p3

    invoke-direct/range {v11 .. v18}, Landroidx/media3/extractor/mp4/TrackEncryptionBox;-><init>(ZLjava/lang/String;I[BII[B)V

    return-object v11

    .line 2288
    .end local v5    # "fullAtom":I
    .end local v6    # "version":I
    .end local v12    # "defaultIsProtected":Z
    .end local v14    # "defaultPerSampleIvSize":I
    .end local v15    # "defaultKeyId":[B
    .end local v16    # "defaultCryptByteBlock":I
    .end local v17    # "defaultSkipByteBlock":I
    .end local v18    # "constantIv":[B
    :cond_3
    add-int/2addr v1, v2

    .line 2289
    .end local v2    # "childAtomSize":I
    .end local v4    # "childAtomType":I
    goto :goto_0

    .line 2290
    :cond_4
    const/4 v2, 0x0

    return-object v2
.end method

.method public static parseStbl(Landroidx/media3/extractor/mp4/Track;Landroidx/media3/container/Mp4Box$ContainerBox;Landroidx/media3/extractor/GaplessInfoHolder;)Landroidx/media3/extractor/mp4/TrackSampleTable;
    .locals 76
    .param p0, "track"    # Landroidx/media3/extractor/mp4/Track;
    .param p1, "stblBox"    # Landroidx/media3/container/Mp4Box$ContainerBox;
    .param p2, "gaplessInfoHolder"    # Landroidx/media3/extractor/GaplessInfoHolder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 410
    move-object/from16 v1, p0

    move-object/from16 v9, p1

    const v0, 0x7374737a

    invoke-virtual {v9, v0}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v11

    .line 411
    .local v11, "stszAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-eqz v11, :cond_0

    .line 412
    new-instance v2, Landroidx/media3/extractor/mp4/BoxParser$StszSampleSizeBox;

    iget-object v3, v1, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    invoke-direct {v2, v11, v3}, Landroidx/media3/extractor/mp4/BoxParser$StszSampleSizeBox;-><init>(Landroidx/media3/container/Mp4Box$LeafBox;Landroidx/media3/common/Format;)V

    move-object v12, v2

    .local v2, "sampleSizeBox":Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;
    goto :goto_0

    .line 414
    .end local v2    # "sampleSizeBox":Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;
    :cond_0
    const v2, 0x73747a32

    invoke-virtual {v9, v2}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v2

    .line 415
    .local v2, "stz2Atom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-eqz v2, :cond_35

    .line 419
    new-instance v3, Landroidx/media3/extractor/mp4/BoxParser$Stz2SampleSizeBox;

    invoke-direct {v3, v2}, Landroidx/media3/extractor/mp4/BoxParser$Stz2SampleSizeBox;-><init>(Landroidx/media3/container/Mp4Box$LeafBox;)V

    move-object v12, v3

    .line 422
    .end local v2    # "stz2Atom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v12, "sampleSizeBox":Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;
    :goto_0
    invoke-interface {v12}, Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;->getSampleCount()I

    move-result v13

    .line 423
    .local v13, "sampleCount":I
    const/4 v2, 0x0

    if-nez v13, :cond_1

    .line 424
    new-instance v0, Landroidx/media3/extractor/mp4/TrackSampleTable;

    new-array v3, v2, [J

    move-object v4, v3

    new-array v3, v2, [I

    new-array v5, v2, [J

    new-array v6, v2, [I

    const-wide/16 v7, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v8}, Landroidx/media3/extractor/mp4/TrackSampleTable;-><init>(Landroidx/media3/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v0

    .line 434
    :cond_1
    iget v3, v1, Landroidx/media3/extractor/mp4/Track;->type:I

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    if-ne v3, v4, :cond_2

    iget-wide v7, v1, Landroidx/media3/extractor/mp4/Track;->mediaDurationUs:J

    cmp-long v3, v7, v5

    if-lez v3, :cond_2

    .line 435
    int-to-float v3, v13

    iget-wide v7, v1, Landroidx/media3/extractor/mp4/Track;->mediaDurationUs:J

    long-to-float v7, v7

    const v8, 0x49742400    # 1000000.0f

    div-float/2addr v7, v8

    div-float/2addr v3, v7

    .line 436
    .local v3, "frameRate":F
    iget-object v7, v1, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    invoke-virtual {v7}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v7

    .line 437
    .local v7, "format":Landroidx/media3/common/Format;
    invoke-virtual {v1, v7}, Landroidx/media3/extractor/mp4/Track;->copyWithFormat(Landroidx/media3/common/Format;)Landroidx/media3/extractor/mp4/Track;

    move-result-object v1

    move-object v15, v1

    .end local p0    # "track":Landroidx/media3/extractor/mp4/Track;
    .local v1, "track":Landroidx/media3/extractor/mp4/Track;
    goto :goto_1

    .line 441
    .end local v1    # "track":Landroidx/media3/extractor/mp4/Track;
    .end local v3    # "frameRate":F
    .end local v7    # "format":Landroidx/media3/common/Format;
    .restart local p0    # "track":Landroidx/media3/extractor/mp4/Track;
    :cond_2
    move-object v15, v1

    .end local p0    # "track":Landroidx/media3/extractor/mp4/Track;
    .local v15, "track":Landroidx/media3/extractor/mp4/Track;
    :goto_1
    const/4 v1, 0x0

    .line 442
    .local v1, "chunkOffsetsAreLongs":Z
    const v3, 0x7374636f

    invoke-virtual {v9, v3}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v3

    .line 443
    .local v3, "chunkOffsetsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-nez v3, :cond_3

    .line 444
    const/4 v1, 0x1

    .line 445
    const v7, 0x636f3634

    invoke-virtual {v9, v7}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v7

    invoke-static {v7}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v3, v7

    check-cast v3, Landroidx/media3/container/Mp4Box$LeafBox;

    .line 447
    :cond_3
    iget-object v7, v3, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 449
    .local v7, "chunkOffsets":Landroidx/media3/common/util/ParsableByteArray;
    const v8, 0x73747363

    invoke-virtual {v9, v8}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v8

    invoke-static {v8}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/media3/container/Mp4Box$LeafBox;

    iget-object v8, v8, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 451
    .local v8, "stsc":Landroidx/media3/common/util/ParsableByteArray;
    const v14, 0x73747473

    invoke-virtual {v9, v14}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v14

    invoke-static {v14}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/media3/container/Mp4Box$LeafBox;

    iget-object v14, v14, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 453
    .local v14, "stts":Landroidx/media3/common/util/ParsableByteArray;
    move-wide/from16 v16, v5

    const v5, 0x73747373

    invoke-virtual {v9, v5}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v5

    .line 454
    .local v5, "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-eqz v5, :cond_4

    iget-object v6, v5, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    .line 456
    .local v6, "stss":Landroidx/media3/common/util/ParsableByteArray;
    :goto_2
    const v0, 0x63747473

    invoke-virtual {v9, v0}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v0

    .line 457
    .local v0, "cttsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    if-eqz v0, :cond_5

    move/from16 v19, v2

    iget-object v2, v0, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    move-object/from16 v18, v2

    goto :goto_3

    :cond_5
    move/from16 v19, v2

    const/16 v18, 0x0

    :goto_3
    move-object/from16 v2, v18

    .line 460
    .local v2, "ctts":Landroidx/media3/common/util/ParsableByteArray;
    new-instance v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;

    invoke-direct {v4, v8, v7, v1}, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;-><init>(Landroidx/media3/common/util/ParsableByteArray;Landroidx/media3/common/util/ParsableByteArray;Z)V

    .line 463
    .local v4, "chunkIterator":Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;
    move-object/from16 p0, v0

    .end local v0    # "cttsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local p0, "cttsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    const/16 v0, 0xc

    invoke-virtual {v14, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 464
    invoke-virtual {v14}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v18

    const/4 v0, 0x1

    add-int/lit8 v18, v18, -0x1

    .line 465
    .local v18, "remainingTimestampDeltaChanges":I
    invoke-virtual {v14}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v22

    .line 466
    .local v22, "remainingSamplesAtTimestampDelta":I
    move/from16 v23, v0

    invoke-virtual {v14}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v0

    .line 469
    .local v0, "timestampDeltaInTimeUnits":I
    const/16 v24, 0x0

    .line 470
    .local v24, "remainingSamplesAtTimestampOffset":I
    const/16 v25, 0x0

    .line 471
    .local v25, "remainingTimestampOffsetChanges":I
    const/16 v26, 0x0

    .line 472
    .local v26, "timestampOffset":I
    if-eqz v2, :cond_6

    .line 473
    move/from16 v27, v1

    const/16 v1, 0xc

    .end local v1    # "chunkOffsetsAreLongs":Z
    .local v27, "chunkOffsetsAreLongs":Z
    invoke-virtual {v2, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 474
    invoke-virtual {v2}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v25

    goto :goto_4

    .line 472
    .end local v27    # "chunkOffsetsAreLongs":Z
    .restart local v1    # "chunkOffsetsAreLongs":Z
    :cond_6
    move/from16 v27, v1

    .line 477
    .end local v1    # "chunkOffsetsAreLongs":Z
    .restart local v27    # "chunkOffsetsAreLongs":Z
    :goto_4
    const/4 v1, -0x1

    .line 478
    .local v1, "nextSynchronizationSampleIndex":I
    const/16 v28, 0x0

    .line 479
    .local v28, "remainingSynchronizationSamples":I
    if-eqz v6, :cond_8

    .line 480
    move/from16 v29, v1

    const/16 v1, 0xc

    .end local v1    # "nextSynchronizationSampleIndex":I
    .local v29, "nextSynchronizationSampleIndex":I
    invoke-virtual {v6, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 481
    invoke-virtual {v6}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v28

    .line 482
    if-lez v28, :cond_7

    .line 483
    invoke-virtual {v6}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .end local v29    # "nextSynchronizationSampleIndex":I
    .restart local v1    # "nextSynchronizationSampleIndex":I
    goto :goto_5

    .line 486
    .end local v1    # "nextSynchronizationSampleIndex":I
    .restart local v29    # "nextSynchronizationSampleIndex":I
    :cond_7
    const/4 v6, 0x0

    move/from16 v1, v29

    goto :goto_5

    .line 479
    .end local v29    # "nextSynchronizationSampleIndex":I
    .restart local v1    # "nextSynchronizationSampleIndex":I
    :cond_8
    move/from16 v29, v1

    .line 491
    :goto_5
    move/from16 v21, v1

    .end local v1    # "nextSynchronizationSampleIndex":I
    .local v21, "nextSynchronizationSampleIndex":I
    invoke-interface {v12}, Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;->getFixedSampleSize()I

    move-result v1

    .line 492
    .local v1, "fixedSampleSize":I
    move-object/from16 v29, v2

    .end local v2    # "ctts":Landroidx/media3/common/util/ParsableByteArray;
    .local v29, "ctts":Landroidx/media3/common/util/ParsableByteArray;
    iget-object v2, v15, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iget-object v2, v2, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 493
    .local v2, "sampleMimeType":Ljava/lang/String;
    move-object/from16 v30, v3

    .end local v3    # "chunkOffsetsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v30, "chunkOffsetsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    const/4 v3, -0x1

    if-eq v1, v3, :cond_a

    .line 495
    const-string v3, "audio/raw"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 496
    const-string v3, "audio/g711-mlaw"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 497
    const-string v3, "audio/g711-alaw"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    if-nez v18, :cond_a

    if-nez v25, :cond_a

    if-nez v28, :cond_a

    move/from16 v3, v23

    goto :goto_6

    :cond_a
    move/from16 v3, v19

    .line 504
    .local v3, "rechunkFixedSizeSamples":Z
    :goto_6
    const/16 v31, 0x0

    .line 507
    .local v31, "maximumSize":I
    const-wide/16 v32, 0x0

    .line 510
    .local v32, "timestampTimeUnits":J
    if-eqz v3, :cond_c

    .line 511
    move-object/from16 v34, v2

    .end local v2    # "sampleMimeType":Ljava/lang/String;
    .local v34, "sampleMimeType":Ljava/lang/String;
    iget v2, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->length:I

    new-array v2, v2, [J

    .line 512
    .local v2, "chunkOffsetsBytes":[J
    move/from16 v35, v3

    .end local v3    # "rechunkFixedSizeSamples":Z
    .local v35, "rechunkFixedSizeSamples":Z
    iget v3, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->length:I

    new-array v3, v3, [I

    .line 513
    .local v3, "chunkSampleCounts":[I
    :goto_7
    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->moveNext()Z

    move-result v36

    if-eqz v36, :cond_b

    .line 514
    move-object/from16 v36, v5

    .end local v5    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v36, "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    iget v5, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->index:I

    move/from16 v38, v5

    move-object/from16 v37, v6

    .end local v6    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .local v37, "stss":Landroidx/media3/common/util/ParsableByteArray;
    iget-wide v5, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->offset:J

    aput-wide v5, v2, v38

    .line 515
    iget v5, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->index:I

    iget v6, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->numSamples:I

    aput v6, v3, v5

    move-object/from16 v5, v36

    move-object/from16 v6, v37

    goto :goto_7

    .line 517
    .end local v36    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v37    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v5    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .restart local v6    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    :cond_b
    move-object/from16 v36, v5

    move-object/from16 v37, v6

    .end local v5    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v6    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v36    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .restart local v37    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    int-to-long v5, v0

    .line 518
    invoke-static {v1, v2, v3, v5, v6}, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker;->rechunk(I[J[IJ)Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;

    move-result-object v5

    .line 520
    .local v5, "rechunkedResults":Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;
    iget-object v6, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->offsets:[J

    .line 521
    .local v6, "offsets":[J
    move/from16 v38, v0

    .end local v0    # "timestampDeltaInTimeUnits":I
    .local v38, "timestampDeltaInTimeUnits":I
    iget-object v0, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->sizes:[I

    .line 522
    .local v0, "sizes":[I
    move-object/from16 v39, v0

    .end local v0    # "sizes":[I
    .local v39, "sizes":[I
    iget v0, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->maximumSize:I

    .line 523
    .end local v31    # "maximumSize":I
    .local v0, "maximumSize":I
    move/from16 v31, v0

    .end local v0    # "maximumSize":I
    .restart local v31    # "maximumSize":I
    iget-object v0, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->timestamps:[J

    .line 524
    .local v0, "timestamps":[J
    move-object/from16 v40, v0

    .end local v0    # "timestamps":[J
    .local v40, "timestamps":[J
    iget-object v0, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->flags:[I

    .line 525
    .local v0, "flags":[I
    iget-wide v2, v5, Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;->duration:J

    .line 526
    .end local v3    # "chunkSampleCounts":[I
    .end local v5    # "rechunkedResults":Landroidx/media3/extractor/mp4/FixedSampleSizeRechunker$Results;
    .local v2, "duration":J
    move-object/from16 v20, v0

    move-wide/from16 v47, v2

    move/from16 v42, v18

    move/from16 v43, v22

    move/from16 v45, v24

    move/from16 v2, v25

    move/from16 v18, v31

    move-object/from16 v0, v40

    move/from16 v24, v1

    move-object/from16 v25, v7

    move-object/from16 v31, v12

    move-object/from16 v22, v14

    move/from16 v1, v21

    move/from16 v12, v28

    move-object/from16 v28, v11

    move/from16 v11, v26

    move-object/from16 v26, v8

    move-wide/from16 v74, v16

    move-object/from16 v16, v6

    move-object/from16 v17, v39

    move-wide/from16 v39, v74

    const/4 v3, 0x2

    goto/16 :goto_13

    .line 527
    .end local v34    # "sampleMimeType":Ljava/lang/String;
    .end local v35    # "rechunkFixedSizeSamples":Z
    .end local v36    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v37    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .end local v38    # "timestampDeltaInTimeUnits":I
    .end local v39    # "sizes":[I
    .end local v40    # "timestamps":[J
    .local v0, "timestampDeltaInTimeUnits":I
    .local v2, "sampleMimeType":Ljava/lang/String;
    .local v3, "rechunkFixedSizeSamples":Z
    .local v5, "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v6, "stss":Landroidx/media3/common/util/ParsableByteArray;
    :cond_c
    move/from16 v38, v0

    move-object/from16 v34, v2

    move/from16 v35, v3

    move-object/from16 v36, v5

    move-object/from16 v37, v6

    .end local v0    # "timestampDeltaInTimeUnits":I
    .end local v2    # "sampleMimeType":Ljava/lang/String;
    .end local v3    # "rechunkFixedSizeSamples":Z
    .end local v5    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v6    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v34    # "sampleMimeType":Ljava/lang/String;
    .restart local v35    # "rechunkFixedSizeSamples":Z
    .restart local v36    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .restart local v37    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v38    # "timestampDeltaInTimeUnits":I
    new-array v0, v13, [J

    .line 528
    .local v0, "offsets":[J
    new-array v2, v13, [I

    .line 529
    .local v2, "sizes":[I
    new-array v3, v13, [J

    .line 530
    .local v3, "timestamps":[J
    new-array v5, v13, [I

    .line 531
    .local v5, "flags":[I
    const-wide/16 v39, 0x0

    .line 532
    .local v39, "offset":J
    const/4 v6, 0x0

    .line 534
    .local v6, "remainingSamplesInChunk":I
    const/16 v41, 0x0

    move/from16 v9, v26

    move-object/from16 v26, v8

    move/from16 v8, v22

    move-object/from16 v22, v14

    move/from16 v14, v31

    move-object/from16 v31, v12

    move/from16 v12, v28

    move-object/from16 v28, v11

    move v11, v9

    move/from16 v9, v24

    move/from16 v10, v41

    move/from16 v24, v1

    move/from16 v1, v21

    move/from16 v21, v25

    move-object/from16 v25, v7

    move/from16 v7, v18

    move/from16 v18, v6

    move/from16 v6, v38

    .end local v38    # "timestampDeltaInTimeUnits":I
    .local v1, "nextSynchronizationSampleIndex":I
    .local v6, "timestampDeltaInTimeUnits":I
    .local v7, "remainingTimestampDeltaChanges":I
    .local v8, "remainingSamplesAtTimestampDelta":I
    .local v9, "remainingSamplesAtTimestampOffset":I
    .local v10, "i":I
    .local v11, "timestampOffset":I
    .local v12, "remainingSynchronizationSamples":I
    .local v14, "maximumSize":I
    .local v18, "remainingSamplesInChunk":I
    .local v21, "remainingTimestampOffsetChanges":I
    .local v22, "stts":Landroidx/media3/common/util/ParsableByteArray;
    .local v24, "fixedSampleSize":I
    .local v25, "chunkOffsets":Landroidx/media3/common/util/ParsableByteArray;
    .local v26, "stsc":Landroidx/media3/common/util/ParsableByteArray;
    .local v28, "stszAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v31, "sampleSizeBox":Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;
    :goto_8
    move/from16 v38, v9

    .end local v9    # "remainingSamplesAtTimestampOffset":I
    .local v38, "remainingSamplesAtTimestampOffset":I
    const-string v9, "BoxParsers"

    if-ge v10, v13, :cond_15

    .line 536
    const/16 v41, 0x1

    .line 537
    .local v41, "chunkDataComplete":Z
    :goto_9
    if-nez v18, :cond_d

    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->moveNext()Z

    move-result v42

    move/from16 v41, v42

    if-eqz v42, :cond_d

    .line 538
    move/from16 v42, v7

    move/from16 v43, v8

    .end local v7    # "remainingTimestampDeltaChanges":I
    .end local v8    # "remainingSamplesAtTimestampDelta":I
    .local v42, "remainingTimestampDeltaChanges":I
    .local v43, "remainingSamplesAtTimestampDelta":I
    iget-wide v7, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->offset:J

    .line 539
    .end local v39    # "offset":J
    .local v7, "offset":J
    move-wide/from16 v39, v7

    .end local v7    # "offset":J
    .restart local v39    # "offset":J
    iget v7, v4, Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;->numSamples:I

    move/from16 v18, v7

    move/from16 v7, v42

    move/from16 v8, v43

    .end local v18    # "remainingSamplesInChunk":I
    .local v7, "remainingSamplesInChunk":I
    goto :goto_9

    .line 537
    .end local v42    # "remainingTimestampDeltaChanges":I
    .end local v43    # "remainingSamplesAtTimestampDelta":I
    .local v7, "remainingTimestampDeltaChanges":I
    .restart local v8    # "remainingSamplesAtTimestampDelta":I
    .restart local v18    # "remainingSamplesInChunk":I
    :cond_d
    move/from16 v42, v7

    move/from16 v43, v8

    .line 541
    .end local v7    # "remainingTimestampDeltaChanges":I
    .end local v8    # "remainingSamplesAtTimestampDelta":I
    .restart local v42    # "remainingTimestampDeltaChanges":I
    .restart local v43    # "remainingSamplesAtTimestampDelta":I
    if-nez v41, :cond_e

    .line 542
    const-string v7, "Unexpected end of chunk data"

    invoke-static {v9, v7}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    move v7, v10

    .line 544
    .end local v13    # "sampleCount":I
    .local v7, "sampleCount":I
    invoke-static {v0, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    .line 545
    invoke-static {v2, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    .line 546
    invoke-static {v3, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    .line 547
    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    .line 548
    move-object/from16 v44, v0

    move v13, v7

    move-object v0, v2

    move/from16 v2, v18

    goto/16 :goto_d

    .line 552
    .end local v7    # "sampleCount":I
    .restart local v13    # "sampleCount":I
    :cond_e
    move/from16 v9, v38

    if-eqz v29, :cond_10

    .line 553
    .end local v38    # "remainingSamplesAtTimestampOffset":I
    .restart local v9    # "remainingSamplesAtTimestampOffset":I
    :goto_a
    if-nez v9, :cond_f

    if-lez v21, :cond_f

    .line 554
    invoke-virtual/range {v29 .. v29}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v9

    .line 560
    invoke-virtual/range {v29 .. v29}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 561
    add-int/lit8 v21, v21, -0x1

    goto :goto_a

    .line 563
    :cond_f
    add-int/lit8 v9, v9, -0x1

    .line 566
    :cond_10
    aput-wide v39, v0, v10

    .line 567
    invoke-interface/range {v31 .. v31}, Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;->readNextSampleSize()I

    move-result v7

    aput v7, v2, v10

    .line 568
    aget v7, v2, v10

    if-le v7, v14, :cond_11

    .line 569
    aget v7, v2, v10

    move v14, v7

    .line 571
    :cond_11
    int-to-long v7, v11

    add-long v7, v32, v7

    aput-wide v7, v3, v10

    .line 574
    if-nez v37, :cond_12

    move/from16 v7, v23

    goto :goto_b

    :cond_12
    move/from16 v7, v19

    :goto_b
    aput v7, v5, v10

    .line 575
    if-ne v10, v1, :cond_13

    .line 576
    aput v23, v5, v10

    .line 577
    add-int/lit8 v12, v12, -0x1

    .line 578
    if-lez v12, :cond_13

    .line 579
    invoke-static/range {v37 .. v37}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/common/util/ParsableByteArray;

    invoke-virtual {v7}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v7

    add-int/lit8 v1, v7, -0x1

    .line 584
    :cond_13
    int-to-long v7, v6

    add-long v32, v32, v7

    .line 585
    add-int/lit8 v8, v43, -0x1

    .line 586
    .end local v43    # "remainingSamplesAtTimestampDelta":I
    .restart local v8    # "remainingSamplesAtTimestampDelta":I
    if-nez v8, :cond_14

    if-lez v42, :cond_14

    .line 587
    invoke-virtual/range {v22 .. v22}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v7

    .line 594
    .end local v8    # "remainingSamplesAtTimestampDelta":I
    .local v7, "remainingSamplesAtTimestampDelta":I
    invoke-virtual/range {v22 .. v22}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v6

    .line 595
    add-int/lit8 v8, v42, -0x1

    move/from16 v74, v8

    move v8, v7

    move/from16 v7, v74

    .end local v42    # "remainingTimestampDeltaChanges":I
    .local v8, "remainingTimestampDeltaChanges":I
    goto :goto_c

    .line 598
    .end local v7    # "remainingSamplesAtTimestampDelta":I
    .local v8, "remainingSamplesAtTimestampDelta":I
    .restart local v42    # "remainingTimestampDeltaChanges":I
    :cond_14
    move/from16 v7, v42

    .end local v42    # "remainingTimestampDeltaChanges":I
    .local v7, "remainingTimestampDeltaChanges":I
    :goto_c
    move-object/from16 v44, v0

    .end local v0    # "offsets":[J
    .local v44, "offsets":[J
    aget v0, v2, v10

    move/from16 v38, v1

    .end local v1    # "nextSynchronizationSampleIndex":I
    .local v38, "nextSynchronizationSampleIndex":I
    int-to-long v0, v0

    add-long v39, v39, v0

    .line 599
    nop

    .end local v41    # "chunkDataComplete":Z
    add-int/lit8 v18, v18, -0x1

    .line 534
    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v38

    move-object/from16 v0, v44

    goto/16 :goto_8

    .end local v9    # "remainingSamplesAtTimestampOffset":I
    .end local v44    # "offsets":[J
    .restart local v0    # "offsets":[J
    .restart local v1    # "nextSynchronizationSampleIndex":I
    .local v38, "remainingSamplesAtTimestampOffset":I
    :cond_15
    move-object/from16 v44, v0

    move/from16 v42, v7

    move/from16 v43, v8

    .end local v0    # "offsets":[J
    .end local v7    # "remainingTimestampDeltaChanges":I
    .end local v8    # "remainingSamplesAtTimestampDelta":I
    .restart local v42    # "remainingTimestampDeltaChanges":I
    .restart local v43    # "remainingSamplesAtTimestampDelta":I
    .restart local v44    # "offsets":[J
    move-object v0, v2

    move/from16 v2, v18

    .line 601
    .end local v10    # "i":I
    .end local v18    # "remainingSamplesInChunk":I
    .local v0, "sizes":[I
    .local v2, "remainingSamplesInChunk":I
    :goto_d
    int-to-long v7, v11

    add-long v7, v32, v7

    .line 605
    .local v7, "duration":J
    const/4 v10, 0x1

    .line 606
    .local v10, "isCttsValid":Z
    if-eqz v29, :cond_17

    .line 607
    :goto_e
    if-lez v21, :cond_17

    .line 608
    invoke-virtual/range {v29 .. v29}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedIntToInt()I

    move-result v18

    if-eqz v18, :cond_16

    .line 609
    const/4 v10, 0x0

    .line 610
    goto :goto_f

    .line 612
    :cond_16
    invoke-virtual/range {v29 .. v29}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    .line 613
    add-int/lit8 v21, v21, -0x1

    goto :goto_e

    .line 616
    :cond_17
    :goto_f
    if-nez v12, :cond_19

    if-nez v43, :cond_19

    if-nez v2, :cond_19

    if-nez v42, :cond_19

    if-nez v38, :cond_19

    if-nez v10, :cond_18

    goto :goto_10

    :cond_18
    move-object/from16 v18, v0

    move/from16 v41, v1

    move/from16 v45, v38

    goto :goto_12

    .line 622
    :cond_19
    :goto_10
    move-object/from16 v18, v0

    .end local v0    # "sizes":[I
    .local v18, "sizes":[I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v41, v1

    .end local v1    # "nextSynchronizationSampleIndex":I
    .local v41, "nextSynchronizationSampleIndex":I
    const-string v1, "Inconsistent stbl box for track "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, v15, Landroidx/media3/extractor/mp4/Track;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": remainingSynchronizationSamples "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v43

    .end local v43    # "remainingSamplesAtTimestampDelta":I
    .local v1, "remainingSamplesAtTimestampDelta":I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .end local v1    # "remainingSamplesAtTimestampDelta":I
    .restart local v43    # "remainingSamplesAtTimestampDelta":I
    const-string v1, ", remainingSamplesInChunk "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remainingTimestampDeltaChanges "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v42

    .end local v42    # "remainingTimestampDeltaChanges":I
    .local v1, "remainingTimestampDeltaChanges":I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .end local v1    # "remainingTimestampDeltaChanges":I
    .restart local v42    # "remainingTimestampDeltaChanges":I
    const-string v1, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v38

    .end local v38    # "remainingSamplesAtTimestampOffset":I
    .local v1, "remainingSamplesAtTimestampOffset":I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 636
    if-nez v10, :cond_1a

    const-string v38, ", ctts invalid"

    goto :goto_11

    :cond_1a
    const-string v38, ""

    :goto_11
    move/from16 v45, v1

    move-object/from16 v1, v38

    .end local v1    # "remainingSamplesAtTimestampOffset":I
    .local v45, "remainingSamplesAtTimestampOffset":I
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 622
    invoke-static {v9, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    .end local v2    # "remainingSamplesInChunk":I
    .end local v10    # "isCttsValid":Z
    .end local v39    # "offset":J
    :goto_12
    move-object v0, v3

    move-object/from16 v20, v5

    move/from16 v38, v6

    move-wide/from16 v47, v7

    move-wide/from16 v39, v16

    move-object/from16 v17, v18

    move/from16 v2, v21

    move/from16 v1, v41

    move-object/from16 v16, v44

    move/from16 v18, v14

    const/4 v3, 0x2

    .end local v3    # "timestamps":[J
    .end local v5    # "flags":[I
    .end local v6    # "timestampDeltaInTimeUnits":I
    .end local v7    # "duration":J
    .end local v14    # "maximumSize":I
    .end local v21    # "remainingTimestampOffsetChanges":I
    .end local v41    # "nextSynchronizationSampleIndex":I
    .end local v44    # "offsets":[J
    .local v0, "timestamps":[J
    .local v1, "nextSynchronizationSampleIndex":I
    .local v2, "remainingTimestampOffsetChanges":I
    .local v16, "offsets":[J
    .local v17, "sizes":[I
    .local v18, "maximumSize":I
    .local v20, "flags":[I
    .local v38, "timestampDeltaInTimeUnits":I
    .local v47, "duration":J
    :goto_13
    const-wide/32 v7, 0xf4240

    iget-wide v9, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    move-wide/from16 v5, v47

    .end local v47    # "duration":J
    .local v5, "duration":J
    invoke-static/range {v5 .. v10}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v7

    .line 641
    .end local v5    # "duration":J
    .local v7, "durationUs":J
    .restart local v47    # "duration":J
    iget-object v5, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    const-wide/32 v9, 0xf4240

    if-nez v5, :cond_1b

    .line 642
    iget-wide v5, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    invoke-static {v0, v9, v10, v5, v6}, Landroidx/media3/common/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 643
    new-instance v14, Landroidx/media3/extractor/mp4/TrackSampleTable;

    move-object/from16 v19, v0

    move-object/from16 v0, v22

    move-wide/from16 v21, v7

    .end local v7    # "durationUs":J
    .end local v22    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .local v0, "stts":Landroidx/media3/common/util/ParsableByteArray;
    .local v19, "timestamps":[J
    .local v21, "durationUs":J
    invoke-direct/range {v14 .. v22}, Landroidx/media3/extractor/mp4/TrackSampleTable;-><init>(Landroidx/media3/extractor/mp4/Track;[J[II[J[IJ)V

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    move-wide/from16 v5, v21

    .end local v19    # "timestamps":[J
    .end local v20    # "flags":[I
    .end local v21    # "durationUs":J
    .local v5, "durationUs":J
    .local v7, "timestamps":[J
    .local v8, "flags":[I
    return-object v14

    .line 654
    .end local v5    # "durationUs":J
    .end local v8    # "flags":[I
    .local v0, "timestamps":[J
    .local v7, "durationUs":J
    .restart local v20    # "flags":[I
    .restart local v22    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    :cond_1b
    move-wide v5, v7

    move-object/from16 v8, v20

    move-object v7, v0

    move-object/from16 v0, v22

    .end local v20    # "flags":[I
    .end local v22    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .local v0, "stts":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v5    # "durationUs":J
    .local v7, "timestamps":[J
    .restart local v8    # "flags":[I
    iget-object v14, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v14, v14

    move/from16 v3, v23

    if-ne v14, v3, :cond_20

    iget v14, v15, Landroidx/media3/extractor/mp4/Track;->type:I

    if-ne v14, v3, :cond_20

    array-length v3, v7

    const/4 v14, 0x2

    if-lt v3, v14, :cond_20

    .line 657
    iget-object v3, v15, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:[J

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    aget-wide v49, v3, v19

    .line 658
    .local v49, "editStartTime":J
    iget-object v3, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    aget-wide v51, v3, v19

    iget-wide v9, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    move-object/from16 v41, v0

    move v3, v1

    .end local v0    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .end local v1    # "nextSynchronizationSampleIndex":I
    .local v3, "nextSynchronizationSampleIndex":I
    .local v41, "stts":Landroidx/media3/common/util/ParsableByteArray;
    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 660
    move-wide/from16 v55, v0

    move-wide/from16 v53, v9

    invoke-static/range {v51 .. v56}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    add-long v51, v49, v0

    .line 662
    .local v51, "editEndTime":J
    move-object/from16 v46, v7

    .end local v7    # "timestamps":[J
    .local v46, "timestamps":[J
    invoke-static/range {v46 .. v52}, Landroidx/media3/extractor/mp4/BoxParser;->canApplyEditWithGaplessInfo([JJJJ)Z

    move-result v0

    .end local v46    # "timestamps":[J
    .restart local v7    # "timestamps":[J
    if-eqz v0, :cond_1f

    .line 663
    sub-long v53, v47, v51

    .line 664
    .local v53, "paddingTimeUnits":J
    aget-wide v0, v7, v19

    sub-long v55, v49, v0

    iget-object v0, v15, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iget v0, v0, Landroidx/media3/common/Format;->sampleRate:I

    int-to-long v0, v0

    iget-wide v9, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 665
    move-wide/from16 v57, v0

    move-wide/from16 v59, v9

    invoke-static/range {v55 .. v60}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    .line 667
    .local v0, "encoderDelay":J
    iget-object v9, v15, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    iget v9, v9, Landroidx/media3/common/Format;->sampleRate:I

    int-to-long v9, v9

    move/from16 v44, v2

    move/from16 v46, v3

    .end local v2    # "remainingTimestampOffsetChanges":I
    .end local v3    # "nextSynchronizationSampleIndex":I
    .local v44, "remainingTimestampOffsetChanges":I
    .local v46, "nextSynchronizationSampleIndex":I
    iget-wide v2, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 668
    move-wide/from16 v57, v2

    move-wide/from16 v55, v9

    invoke-static/range {v53 .. v58}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v2

    .line 669
    .local v2, "encoderPadding":J
    cmp-long v9, v0, v39

    if-nez v9, :cond_1d

    cmp-long v9, v2, v39

    if-eqz v9, :cond_1c

    goto :goto_14

    :cond_1c
    move-object/from16 v10, p2

    goto :goto_15

    :cond_1d
    :goto_14
    const-wide/32 v9, 0x7fffffff

    cmp-long v14, v0, v9

    if-gtz v14, :cond_1e

    cmp-long v9, v2, v9

    if-gtz v9, :cond_1e

    .line 672
    long-to-int v9, v0

    move-object/from16 v10, p2

    iput v9, v10, Landroidx/media3/extractor/GaplessInfoHolder;->encoderDelay:I

    .line 673
    long-to-int v9, v2

    iput v9, v10, Landroidx/media3/extractor/GaplessInfoHolder;->encoderPadding:I

    .line 674
    move-wide/from16 v55, v0

    .end local v0    # "encoderDelay":J
    .local v55, "encoderDelay":J
    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    move-wide/from16 v57, v2

    const-wide/32 v2, 0xf4240

    .end local v2    # "encoderPadding":J
    .local v57, "encoderPadding":J
    invoke-static {v7, v2, v3, v0, v1}, Landroidx/media3/common/util/Util;->scaleLargeTimestampsInPlace([JJJ)V

    .line 675
    iget-object v0, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    aget-wide v59, v0, v19

    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 676
    const-wide/32 v61, 0xf4240

    move-wide/from16 v63, v0

    invoke-static/range {v59 .. v64}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v21

    .line 678
    .local v21, "editedDurationUs":J
    new-instance v14, Landroidx/media3/extractor/mp4/TrackSampleTable;

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    .end local v7    # "timestamps":[J
    .end local v8    # "flags":[I
    .restart local v19    # "timestamps":[J
    .restart local v20    # "flags":[I
    invoke-direct/range {v14 .. v22}, Landroidx/media3/extractor/mp4/TrackSampleTable;-><init>(Landroidx/media3/extractor/mp4/Track;[J[II[J[IJ)V

    .end local v19    # "timestamps":[J
    .end local v20    # "flags":[I
    .restart local v7    # "timestamps":[J
    .restart local v8    # "flags":[I
    return-object v14

    .line 669
    .end local v21    # "editedDurationUs":J
    .end local v55    # "encoderDelay":J
    .end local v57    # "encoderPadding":J
    .restart local v0    # "encoderDelay":J
    .restart local v2    # "encoderPadding":J
    :cond_1e
    move-object/from16 v10, p2

    move-wide/from16 v55, v0

    move-wide/from16 v57, v2

    .end local v0    # "encoderDelay":J
    .end local v2    # "encoderPadding":J
    .restart local v55    # "encoderDelay":J
    .restart local v57    # "encoderPadding":J
    goto :goto_15

    .line 662
    .end local v44    # "remainingTimestampOffsetChanges":I
    .end local v46    # "nextSynchronizationSampleIndex":I
    .end local v53    # "paddingTimeUnits":J
    .end local v55    # "encoderDelay":J
    .end local v57    # "encoderPadding":J
    .local v2, "remainingTimestampOffsetChanges":I
    .restart local v3    # "nextSynchronizationSampleIndex":I
    :cond_1f
    move-object/from16 v10, p2

    move/from16 v44, v2

    move/from16 v46, v3

    .end local v2    # "remainingTimestampOffsetChanges":I
    .end local v3    # "nextSynchronizationSampleIndex":I
    .restart local v44    # "remainingTimestampOffsetChanges":I
    .restart local v46    # "nextSynchronizationSampleIndex":I
    goto :goto_15

    .line 654
    .end local v41    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .end local v44    # "remainingTimestampOffsetChanges":I
    .end local v46    # "nextSynchronizationSampleIndex":I
    .end local v49    # "editStartTime":J
    .end local v51    # "editEndTime":J
    .local v0, "stts":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v1    # "nextSynchronizationSampleIndex":I
    .restart local v2    # "remainingTimestampOffsetChanges":I
    :cond_20
    move-object/from16 v10, p2

    move-object/from16 v41, v0

    move/from16 v46, v1

    move/from16 v44, v2

    .line 684
    .end local v0    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .end local v1    # "nextSynchronizationSampleIndex":I
    .end local v2    # "remainingTimestampOffsetChanges":I
    .restart local v41    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .restart local v44    # "remainingTimestampOffsetChanges":I
    .restart local v46    # "nextSynchronizationSampleIndex":I
    :goto_15
    iget-object v0, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v0, v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_22

    iget-object v0, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    aget-wide v1, v0, v19

    cmp-long v0, v1, v39

    if-nez v0, :cond_22

    .line 688
    iget-object v0, v15, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:[J

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    aget-wide v1, v0, v19

    .line 689
    .local v1, "editStartTime":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_16
    array-length v3, v7

    if-ge v0, v3, :cond_21

    .line 690
    aget-wide v19, v7, v0

    sub-long v49, v19, v1

    move-wide/from16 v39, v1

    move v2, v0

    .end local v0    # "i":I
    .end local v1    # "editStartTime":J
    .local v2, "i":I
    .local v39, "editStartTime":J
    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 691
    const-wide/32 v51, 0xf4240

    move-wide/from16 v53, v0

    invoke-static/range {v49 .. v54}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    aput-wide v0, v7, v2

    .line 689
    add-int/lit8 v0, v2, 0x1

    move-wide/from16 v1, v39

    .end local v2    # "i":I
    .restart local v0    # "i":I
    goto :goto_16

    .end local v39    # "editStartTime":J
    .restart local v1    # "editStartTime":J
    :cond_21
    move-wide/from16 v39, v1

    move v2, v0

    .line 694
    .end local v0    # "i":I
    .end local v1    # "editStartTime":J
    .restart local v39    # "editStartTime":J
    sub-long v49, v47, v39

    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 695
    const-wide/32 v51, 0xf4240

    move-wide/from16 v53, v0

    invoke-static/range {v49 .. v54}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v21

    .line 696
    .end local v5    # "durationUs":J
    .local v21, "durationUs":J
    new-instance v14, Landroidx/media3/extractor/mp4/TrackSampleTable;

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    .end local v7    # "timestamps":[J
    .end local v8    # "flags":[I
    .restart local v19    # "timestamps":[J
    .restart local v20    # "flags":[I
    invoke-direct/range {v14 .. v22}, Landroidx/media3/extractor/mp4/TrackSampleTable;-><init>(Landroidx/media3/extractor/mp4/Track;[J[II[J[IJ)V

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    .end local v16    # "offsets":[J
    .end local v17    # "sizes":[I
    .end local v19    # "timestamps":[J
    .end local v20    # "flags":[I
    .local v0, "offsets":[J
    .local v1, "sizes":[I
    .restart local v7    # "timestamps":[J
    .restart local v8    # "flags":[I
    return-object v14

    .line 684
    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .end local v21    # "durationUs":J
    .end local v39    # "editStartTime":J
    .restart local v5    # "durationUs":J
    .restart local v16    # "offsets":[J
    .restart local v17    # "sizes":[I
    :cond_22
    move-object/from16 v0, v16

    move-object/from16 v1, v17

    .line 704
    .end local v16    # "offsets":[J
    .end local v17    # "sizes":[I
    .restart local v0    # "offsets":[J
    .restart local v1    # "sizes":[I
    iget v2, v15, Landroidx/media3/extractor/mp4/Track;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_23

    const/4 v2, 0x1

    goto :goto_17

    :cond_23
    move/from16 v2, v19

    .line 707
    .local v2, "omitZeroDurationClippedSample":Z
    :goto_17
    const/4 v3, 0x0

    .line 708
    .local v3, "editedSampleCount":I
    const/4 v9, 0x0

    .line 709
    .local v9, "nextSampleIndex":I
    const/4 v14, 0x0

    .line 710
    .local v14, "copyMetadata":Z
    move/from16 v16, v3

    .end local v3    # "editedSampleCount":I
    .local v16, "editedSampleCount":I
    iget-object v3, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v3, v3

    new-array v3, v3, [I

    .line 711
    .local v3, "startIndices":[I
    move-object/from16 v17, v3

    .end local v3    # "startIndices":[I
    .local v17, "startIndices":[I
    iget-object v3, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v3, v3

    new-array v3, v3, [I

    .line 712
    .local v3, "endIndices":[I
    move-object/from16 v21, v3

    .end local v3    # "endIndices":[I
    .local v21, "endIndices":[I
    iget-object v3, v15, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:[J

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    .line 713
    .local v3, "editListMediaTimes":[J
    const/16 v22, 0x0

    move/from16 v74, v22

    move-object/from16 v22, v3

    move/from16 v3, v74

    move/from16 v74, v14

    move v14, v9

    move/from16 v9, v16

    move/from16 v16, v74

    .local v3, "i":I
    .local v9, "editedSampleCount":I
    .local v14, "nextSampleIndex":I
    .local v16, "copyMetadata":Z
    .local v22, "editListMediaTimes":[J
    :goto_18
    move-object/from16 v49, v4

    .end local v4    # "chunkIterator":Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;
    .local v49, "chunkIterator":Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;
    iget-object v4, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v4, v4

    if-ge v3, v4, :cond_28

    .line 714
    move/from16 v50, v3

    .end local v3    # "i":I
    .local v50, "i":I
    aget-wide v3, v22, v50

    .line 715
    .local v3, "editMediaTime":J
    const-wide/16 v51, -0x1

    cmp-long v51, v3, v51

    if-eqz v51, :cond_27

    .line 716
    move-wide/from16 v51, v5

    .end local v5    # "durationUs":J
    .local v51, "durationUs":J
    iget-object v5, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    aget-wide v53, v5, v50

    iget-wide v5, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    move-wide/from16 v55, v5

    iget-wide v5, v15, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 717
    move-wide/from16 v57, v5

    invoke-static/range {v53 .. v58}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v5

    .line 728
    .local v5, "editDuration":J
    nop

    .line 729
    move-wide/from16 v53, v5

    const/4 v5, 0x1

    .end local v5    # "editDuration":J
    .local v53, "editDuration":J
    invoke-static {v7, v3, v4, v5, v5}, Landroidx/media3/common/util/Util;->binarySearchFloor([JJZZ)I

    move-result v6

    aput v6, v17, v50

    .line 731
    :goto_19
    aget v6, v17, v50

    if-ltz v6, :cond_24

    aget v6, v17, v50

    aget v6, v8, v6

    and-int/2addr v6, v5

    if-nez v6, :cond_24

    .line 732
    aget v6, v17, v50

    sub-int/2addr v6, v5

    aput v6, v17, v50

    const/4 v5, 0x1

    goto :goto_19

    .line 738
    :cond_24
    add-long v5, v3, v53

    .line 739
    move-wide/from16 v55, v3

    move/from16 v3, v19

    .end local v3    # "editMediaTime":J
    .local v55, "editMediaTime":J
    invoke-static {v7, v5, v6, v2, v3}, Landroidx/media3/common/util/Util;->binarySearchCeil([JJZZ)I

    move-result v4

    aput v4, v21, v50

    .line 744
    iget v4, v15, Landroidx/media3/extractor/mp4/Track;->type:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_25

    .line 749
    :goto_1a
    aget v4, v21, v50

    array-length v6, v7

    const/16 v23, 0x1

    add-int/lit8 v6, v6, -0x1

    if-ge v4, v6, :cond_25

    aget v4, v21, v50

    add-int/lit8 v4, v4, 0x1

    aget-wide v19, v7, v4

    add-long v57, v55, v53

    cmp-long v4, v19, v57

    if-gtz v4, :cond_25

    .line 751
    aget v4, v21, v50

    add-int/lit8 v4, v4, 0x1

    aput v4, v21, v50

    goto :goto_1a

    .line 754
    :cond_25
    aget v4, v21, v50

    aget v6, v17, v50

    sub-int/2addr v4, v6

    add-int/2addr v9, v4

    .line 755
    aget v4, v17, v50

    if-eq v14, v4, :cond_26

    const/4 v4, 0x1

    goto :goto_1b

    :cond_26
    move v4, v3

    :goto_1b
    or-int v4, v16, v4

    .line 756
    .end local v16    # "copyMetadata":Z
    .local v4, "copyMetadata":Z
    aget v6, v21, v50

    move/from16 v16, v4

    move v14, v6

    .end local v14    # "nextSampleIndex":I
    .local v6, "nextSampleIndex":I
    goto :goto_1c

    .line 715
    .end local v4    # "copyMetadata":Z
    .end local v6    # "nextSampleIndex":I
    .end local v51    # "durationUs":J
    .end local v53    # "editDuration":J
    .end local v55    # "editMediaTime":J
    .restart local v3    # "editMediaTime":J
    .local v5, "durationUs":J
    .restart local v14    # "nextSampleIndex":I
    .restart local v16    # "copyMetadata":Z
    :cond_27
    move-wide/from16 v55, v3

    move-wide/from16 v51, v5

    move/from16 v3, v19

    const/4 v5, 0x2

    .line 713
    .end local v3    # "editMediaTime":J
    .end local v5    # "durationUs":J
    .restart local v51    # "durationUs":J
    :goto_1c
    add-int/lit8 v4, v50, 0x1

    move/from16 v19, v3

    move v3, v4

    move-object/from16 v4, v49

    move-wide/from16 v5, v51

    .end local v50    # "i":I
    .local v4, "i":I
    goto/16 :goto_18

    .end local v4    # "i":I
    .end local v51    # "durationUs":J
    .local v3, "i":I
    .restart local v5    # "durationUs":J
    :cond_28
    move/from16 v50, v3

    move-wide/from16 v51, v5

    move/from16 v3, v19

    .line 759
    .end local v3    # "i":I
    .end local v5    # "durationUs":J
    .restart local v51    # "durationUs":J
    if-eq v9, v13, :cond_29

    const/4 v4, 0x1

    goto :goto_1d

    :cond_29
    move v4, v3

    :goto_1d
    or-int v4, v16, v4

    .line 762
    .end local v16    # "copyMetadata":Z
    .local v4, "copyMetadata":Z
    if-eqz v4, :cond_2a

    new-array v5, v9, [J

    move-object/from16 v16, v5

    goto :goto_1e

    :cond_2a
    move-object/from16 v16, v0

    :goto_1e
    move-object/from16 v5, v16

    .line 763
    .local v5, "editedOffsets":[J
    if-eqz v4, :cond_2b

    new-array v6, v9, [I

    move-object/from16 v56, v6

    goto :goto_1f

    :cond_2b
    move-object/from16 v56, v1

    :goto_1f
    move-object/from16 v6, v56

    .line 764
    .local v6, "editedSizes":[I
    if-eqz v4, :cond_2c

    goto :goto_20

    :cond_2c
    move/from16 v3, v18

    .line 765
    .local v3, "editedMaximumSize":I
    :goto_20
    if-eqz v4, :cond_2d

    move/from16 v16, v2

    .end local v2    # "omitZeroDurationClippedSample":Z
    .local v16, "omitZeroDurationClippedSample":Z
    new-array v2, v9, [I

    move-object/from16 v59, v2

    goto :goto_21

    .end local v16    # "omitZeroDurationClippedSample":Z
    .restart local v2    # "omitZeroDurationClippedSample":Z
    :cond_2d
    move/from16 v16, v2

    .end local v2    # "omitZeroDurationClippedSample":Z
    .restart local v16    # "omitZeroDurationClippedSample":Z
    move-object/from16 v59, v8

    :goto_21
    move-object/from16 v2, v59

    .line 766
    .local v2, "editedFlags":[I
    move/from16 v19, v3

    .end local v3    # "editedMaximumSize":I
    .local v19, "editedMaximumSize":I
    new-array v3, v9, [J

    .line 767
    .local v3, "editedTimestamps":[J
    const-wide/16 v53, 0x0

    .line 768
    .local v53, "pts":J
    const/16 v20, 0x0

    .line 769
    .local v20, "sampleIndex":I
    const/16 v50, 0x0

    .line 770
    .local v50, "hasPrerollSamples":Z
    const/16 v55, 0x0

    move-object/from16 v58, v3

    move/from16 v57, v19

    move/from16 v3, v20

    move-wide/from16 v59, v53

    move/from16 v19, v4

    move/from16 v4, v55

    .end local v20    # "sampleIndex":I
    .end local v53    # "pts":J
    .local v3, "sampleIndex":I
    .local v4, "i":I
    .local v19, "copyMetadata":Z
    .local v57, "editedMaximumSize":I
    .local v58, "editedTimestamps":[J
    .local v59, "pts":J
    :goto_22
    move-object/from16 v20, v7

    .end local v7    # "timestamps":[J
    .local v20, "timestamps":[J
    iget-object v7, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    array-length v7, v7

    if-ge v4, v7, :cond_33

    .line 771
    iget-object v7, v15, Landroidx/media3/extractor/mp4/Track;->editListMediaTimes:[J

    aget-wide v53, v7, v4

    .line 772
    .local v53, "editMediaTime":J
    aget v7, v17, v4

    .line 773
    .local v7, "startIndex":I
    move/from16 v55, v4

    .end local v4    # "i":I
    .local v55, "i":I
    aget v4, v21, v55

    .line 774
    .local v4, "endIndex":I
    if-eqz v19, :cond_2e

    .line 775
    move/from16 v65, v9

    .end local v9    # "editedSampleCount":I
    .local v65, "editedSampleCount":I
    sub-int v9, v4, v7

    .line 776
    .local v9, "count":I
    invoke-static {v0, v7, v5, v3, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 777
    invoke-static {v1, v7, v6, v3, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 778
    invoke-static {v8, v7, v2, v3, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_23

    .line 774
    .end local v65    # "editedSampleCount":I
    .local v9, "editedSampleCount":I
    :cond_2e
    move/from16 v65, v9

    .line 780
    .end local v9    # "editedSampleCount":I
    .restart local v65    # "editedSampleCount":I
    :goto_23
    move v9, v7

    move-object/from16 v66, v0

    move/from16 v0, v57

    .end local v57    # "editedMaximumSize":I
    .local v0, "editedMaximumSize":I
    .local v9, "j":I
    .local v66, "offsets":[J
    :goto_24
    if-ge v9, v4, :cond_32

    .line 781
    const-wide/32 v61, 0xf4240

    move-object/from16 v67, v1

    move-object/from16 v56, v2

    .end local v1    # "sizes":[I
    .end local v2    # "editedFlags":[I
    .local v56, "editedFlags":[I
    .local v67, "sizes":[I
    iget-wide v1, v15, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    move-wide/from16 v63, v1

    invoke-static/range {v59 .. v64}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v1

    .line 782
    .local v1, "ptsUs":J
    aget-wide v61, v20, v9

    sub-long v68, v61, v53

    move-wide/from16 v61, v1

    .end local v1    # "ptsUs":J
    .local v61, "ptsUs":J
    iget-wide v1, v15, Landroidx/media3/extractor/mp4/Track;->timescale:J

    .line 783
    const-wide/32 v70, 0xf4240

    move-wide/from16 v72, v1

    invoke-static/range {v68 .. v73}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v1

    .line 785
    .local v1, "timeInSegmentUs":J
    cmp-long v57, v1, v39

    if-gez v57, :cond_2f

    .line 786
    const/16 v50, 0x1

    .line 788
    :cond_2f
    add-long v63, v61, v1

    aput-wide v63, v58, v3

    .line 789
    if-eqz v19, :cond_30

    move-wide/from16 v63, v1

    .end local v1    # "timeInSegmentUs":J
    .local v63, "timeInSegmentUs":J
    aget v1, v6, v3

    if-le v1, v0, :cond_31

    .line 790
    aget v0, v67, v9

    goto :goto_25

    .line 789
    .end local v63    # "timeInSegmentUs":J
    .restart local v1    # "timeInSegmentUs":J
    :cond_30
    move-wide/from16 v63, v1

    .line 792
    .end local v1    # "timeInSegmentUs":J
    .restart local v63    # "timeInSegmentUs":J
    :cond_31
    :goto_25
    nop

    .end local v61    # "ptsUs":J
    .end local v63    # "timeInSegmentUs":J
    add-int/lit8 v3, v3, 0x1

    .line 780
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, v56

    move-object/from16 v1, v67

    goto :goto_24

    .end local v56    # "editedFlags":[I
    .end local v67    # "sizes":[I
    .local v1, "sizes":[I
    .restart local v2    # "editedFlags":[I
    :cond_32
    move-object/from16 v67, v1

    move-object/from16 v56, v2

    .line 794
    .end local v1    # "sizes":[I
    .end local v2    # "editedFlags":[I
    .end local v9    # "j":I
    .restart local v56    # "editedFlags":[I
    .restart local v67    # "sizes":[I
    iget-object v1, v15, Landroidx/media3/extractor/mp4/Track;->editListDurations:[J

    aget-wide v61, v1, v55

    add-long v59, v59, v61

    .line 770
    .end local v4    # "endIndex":I
    .end local v7    # "startIndex":I
    .end local v53    # "editMediaTime":J
    add-int/lit8 v4, v55, 0x1

    move/from16 v57, v0

    move-object/from16 v7, v20

    move/from16 v9, v65

    move-object/from16 v0, v66

    move-object/from16 v1, v67

    .end local v55    # "i":I
    .local v4, "i":I
    goto/16 :goto_22

    .end local v56    # "editedFlags":[I
    .end local v65    # "editedSampleCount":I
    .end local v66    # "offsets":[J
    .end local v67    # "sizes":[I
    .local v0, "offsets":[J
    .restart local v1    # "sizes":[I
    .restart local v2    # "editedFlags":[I
    .local v9, "editedSampleCount":I
    .restart local v57    # "editedMaximumSize":I
    :cond_33
    move-object/from16 v66, v0

    move-object/from16 v67, v1

    move-object/from16 v56, v2

    move/from16 v55, v4

    move/from16 v65, v9

    .line 796
    .end local v0    # "offsets":[J
    .end local v1    # "sizes":[I
    .end local v2    # "editedFlags":[I
    .end local v4    # "i":I
    .end local v9    # "editedSampleCount":I
    .restart local v56    # "editedFlags":[I
    .restart local v65    # "editedSampleCount":I
    .restart local v66    # "offsets":[J
    .restart local v67    # "sizes":[I
    iget-wide v0, v15, Landroidx/media3/extractor/mp4/Track;->movieTimescale:J

    .line 797
    const-wide/32 v61, 0xf4240

    move-wide/from16 v63, v0

    invoke-static/range {v59 .. v64}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v0

    .line 798
    move-wide/from16 v39, v59

    .end local v59    # "pts":J
    .local v0, "editedDurationUs":J
    .local v39, "pts":J
    if-eqz v50, :cond_34

    .line 799
    iget-object v2, v15, Landroidx/media3/extractor/mp4/Track;->format:Landroidx/media3/common/Format;

    invoke-virtual {v2}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroidx/media3/common/Format$Builder;->setHasPrerollSamples(Z)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v2

    .line 800
    .local v2, "format":Landroidx/media3/common/Format;
    invoke-virtual {v15, v2}, Landroidx/media3/extractor/mp4/Track;->copyWithFormat(Landroidx/media3/common/Format;)Landroidx/media3/extractor/mp4/Track;

    move-result-object v15

    move-object/from16 v54, v15

    goto :goto_26

    .line 798
    .end local v2    # "format":Landroidx/media3/common/Format;
    :cond_34
    move-object/from16 v54, v15

    .line 802
    .end local v15    # "track":Landroidx/media3/extractor/mp4/Track;
    .local v54, "track":Landroidx/media3/extractor/mp4/Track;
    :goto_26
    new-instance v53, Landroidx/media3/extractor/mp4/TrackSampleTable;

    move-wide/from16 v60, v0

    move-object/from16 v55, v5

    move-object/from16 v59, v56

    move-object/from16 v56, v6

    .end local v0    # "editedDurationUs":J
    .end local v5    # "editedOffsets":[J
    .end local v6    # "editedSizes":[I
    .local v55, "editedOffsets":[J
    .local v56, "editedSizes":[I
    .local v59, "editedFlags":[I
    .local v60, "editedDurationUs":J
    invoke-direct/range {v53 .. v61}, Landroidx/media3/extractor/mp4/TrackSampleTable;-><init>(Landroidx/media3/extractor/mp4/Track;[J[II[J[IJ)V

    return-object v53

    .line 416
    .end local v3    # "sampleIndex":I
    .end local v8    # "flags":[I
    .end local v12    # "remainingSynchronizationSamples":I
    .end local v13    # "sampleCount":I
    .end local v14    # "nextSampleIndex":I
    .end local v16    # "omitZeroDurationClippedSample":Z
    .end local v17    # "startIndices":[I
    .end local v18    # "maximumSize":I
    .end local v19    # "copyMetadata":Z
    .end local v20    # "timestamps":[J
    .end local v21    # "endIndices":[I
    .end local v22    # "editListMediaTimes":[J
    .end local v24    # "fixedSampleSize":I
    .end local v25    # "chunkOffsets":Landroidx/media3/common/util/ParsableByteArray;
    .end local v26    # "stsc":Landroidx/media3/common/util/ParsableByteArray;
    .end local v27    # "chunkOffsetsAreLongs":Z
    .end local v28    # "stszAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v29    # "ctts":Landroidx/media3/common/util/ParsableByteArray;
    .end local v30    # "chunkOffsetsAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v31    # "sampleSizeBox":Landroidx/media3/extractor/mp4/BoxParser$SampleSizeBox;
    .end local v32    # "timestampTimeUnits":J
    .end local v34    # "sampleMimeType":Ljava/lang/String;
    .end local v35    # "rechunkFixedSizeSamples":Z
    .end local v36    # "stssAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v37    # "stss":Landroidx/media3/common/util/ParsableByteArray;
    .end local v38    # "timestampDeltaInTimeUnits":I
    .end local v39    # "pts":J
    .end local v41    # "stts":Landroidx/media3/common/util/ParsableByteArray;
    .end local v42    # "remainingTimestampDeltaChanges":I
    .end local v43    # "remainingSamplesAtTimestampDelta":I
    .end local v44    # "remainingTimestampOffsetChanges":I
    .end local v45    # "remainingSamplesAtTimestampOffset":I
    .end local v46    # "nextSynchronizationSampleIndex":I
    .end local v47    # "duration":J
    .end local v49    # "chunkIterator":Landroidx/media3/extractor/mp4/BoxParser$ChunkIterator;
    .end local v50    # "hasPrerollSamples":Z
    .end local v51    # "durationUs":J
    .end local v54    # "track":Landroidx/media3/extractor/mp4/Track;
    .end local v55    # "editedOffsets":[J
    .end local v56    # "editedSizes":[I
    .end local v57    # "editedMaximumSize":I
    .end local v58    # "editedTimestamps":[J
    .end local v59    # "editedFlags":[I
    .end local v60    # "editedDurationUs":J
    .end local v65    # "editedSampleCount":I
    .end local v66    # "offsets":[J
    .end local v67    # "sizes":[I
    .local v2, "stz2Atom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v11, "stszAtom":Landroidx/media3/container/Mp4Box$LeafBox;
    .local p0, "track":Landroidx/media3/extractor/mp4/Track;
    :cond_35
    const-string v0, "Track has no sample table size information"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v0

    throw v0
.end method

.method private static parseStereoViewBox(Landroidx/media3/common/util/ParsableByteArray;II)Landroidx/media3/extractor/mp4/BoxParser$EyesData;
    .locals 12
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 2156
    add-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2157
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 2158
    .local v0, "childPosition":I
    :goto_0
    sub-int v1, v0, p1

    if-ge v1, p2, :cond_6

    .line 2159
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2160
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 2161
    .local v1, "childAtomSize":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    move v4, v3

    goto :goto_1

    :cond_0
    move v4, v2

    :goto_1
    const-string v5, "childAtomSize must be positive"

    invoke-static {v4, v5}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2162
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    const v5, 0x73747269

    if-ne v4, v5, :cond_5

    .line 2164
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 2165
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v5

    and-int/lit8 v5, v5, 0xf

    .line 2166
    .local v5, "striInfo":I
    new-instance v6, Landroidx/media3/extractor/mp4/BoxParser$EyesData;

    new-instance v7, Landroidx/media3/extractor/mp4/BoxParser$StriData;

    and-int/lit8 v8, v5, 0x1

    if-ne v8, v3, :cond_1

    move v8, v3

    goto :goto_2

    :cond_1
    move v8, v2

    :goto_2
    and-int/lit8 v9, v5, 0x2

    const/4 v10, 0x2

    if-ne v9, v10, :cond_2

    move v9, v3

    goto :goto_3

    :cond_2
    move v9, v2

    :goto_3
    and-int/lit8 v10, v5, 0x8

    const/16 v11, 0x8

    if-ne v10, v11, :cond_3

    move v10, v3

    goto :goto_4

    :cond_3
    move v10, v2

    :goto_4
    and-int/lit8 v11, v5, 0x4

    if-ne v11, v4, :cond_4

    move v2, v3

    :cond_4
    invoke-direct {v7, v8, v9, v10, v2}, Landroidx/media3/extractor/mp4/BoxParser$StriData;-><init>(ZZZZ)V

    invoke-direct {v6, v7}, Landroidx/media3/extractor/mp4/BoxParser$EyesData;-><init>(Landroidx/media3/extractor/mp4/BoxParser$StriData;)V

    return-object v6

    .line 2173
    .end local v5    # "striInfo":I
    :cond_5
    add-int/2addr v0, v1

    .line 2174
    .end local v1    # "childAtomSize":I
    goto :goto_0

    .line 2175
    :cond_6
    const/4 v1, 0x0

    return-object v1
.end method

.method private static parseStsd(Landroidx/media3/common/util/ParsableByteArray;IILjava/lang/String;Landroidx/media3/common/DrmInitData;Z)Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .locals 11
    .param p0, "stsd"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "trackId"    # I
    .param p2, "rotationDegrees"    # I
    .param p3, "language"    # Ljava/lang/String;
    .param p4, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p5, "isQuickTime"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1012
    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1013
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 1014
    .local v10, "numberOfEntries":I
    new-instance v6, Landroidx/media3/extractor/mp4/BoxParser$StsdData;

    invoke-direct {v6, v10}, Landroidx/media3/extractor/mp4/BoxParser$StsdData;-><init>(I)V

    .line 1015
    .local v6, "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    const/4 v1, 0x0

    move v8, v1

    .local v8, "i":I
    :goto_0
    if-ge v8, v10, :cond_9

    .line 1016
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v2

    .line 1017
    .local v2, "childStartPosition":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 1018
    .local v3, "childAtomSize":I
    if-lez v3, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    const-string v5, "childAtomSize must be positive"

    invoke-static {v1, v5}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1019
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 1020
    .local v1, "childAtomType":I
    const v5, 0x61766331

    if-eq v1, v5, :cond_7

    const v5, 0x61766333

    if-eq v1, v5, :cond_7

    const v5, 0x656e6376

    if-eq v1, v5, :cond_7

    const v5, 0x6d317620

    if-eq v1, v5, :cond_7

    const v5, 0x6d703476

    if-eq v1, v5, :cond_7

    const v5, 0x68766331

    if-eq v1, v5, :cond_7

    const v5, 0x68657631

    if-eq v1, v5, :cond_7

    const v5, 0x73323633

    if-eq v1, v5, :cond_7

    const v5, 0x48323633

    if-eq v1, v5, :cond_7

    const v5, 0x68323633

    if-eq v1, v5, :cond_7

    const v5, 0x76703038

    if-eq v1, v5, :cond_7

    const v5, 0x76703039

    if-eq v1, v5, :cond_7

    const v5, 0x61763031

    if-eq v1, v5, :cond_7

    const v5, 0x64766176

    if-eq v1, v5, :cond_7

    const v5, 0x64766131

    if-eq v1, v5, :cond_7

    const v5, 0x64766865

    if-eq v1, v5, :cond_7

    const v5, 0x64766831

    if-ne v1, v5, :cond_1

    goto/16 :goto_4

    .line 1047
    :cond_1
    const v5, 0x6d703461

    if-eq v1, v5, :cond_6

    const v5, 0x656e6361

    if-eq v1, v5, :cond_6

    const v5, 0x61632d33

    if-eq v1, v5, :cond_6

    const v5, 0x65632d33

    if-eq v1, v5, :cond_6

    const v5, 0x61632d34

    if-eq v1, v5, :cond_6

    const v5, 0x6d6c7061

    if-eq v1, v5, :cond_6

    const v5, 0x64747363

    if-eq v1, v5, :cond_6

    const v5, 0x64747365

    if-eq v1, v5, :cond_6

    const v5, 0x64747368

    if-eq v1, v5, :cond_6

    const v5, 0x6474736c

    if-eq v1, v5, :cond_6

    const v5, 0x64747378

    if-eq v1, v5, :cond_6

    const v5, 0x73616d72

    if-eq v1, v5, :cond_6

    const v5, 0x73617762

    if-eq v1, v5, :cond_6

    const v5, 0x6c70636d

    if-eq v1, v5, :cond_6

    const v5, 0x736f7774

    if-eq v1, v5, :cond_6

    const v5, 0x74776f73

    if-eq v1, v5, :cond_6

    const v5, 0x2e6d7032

    if-eq v1, v5, :cond_6

    const v5, 0x2e6d7033

    if-eq v1, v5, :cond_6

    const v5, 0x6d686131

    if-eq v1, v5, :cond_6

    const v5, 0x6d686d31

    if-eq v1, v5, :cond_6

    const v5, 0x616c6163

    if-eq v1, v5, :cond_6

    const v5, 0x616c6177

    if-eq v1, v5, :cond_6

    const v5, 0x756c6177

    if-eq v1, v5, :cond_6

    const v5, 0x4f707573

    if-eq v1, v5, :cond_6

    const v5, 0x664c6143

    if-eq v1, v5, :cond_6

    const v5, 0x69616d66

    if-ne v1, v5, :cond_2

    goto :goto_3

    .line 1084
    :cond_2
    const v5, 0x54544d4c

    if-eq v1, v5, :cond_5

    const v5, 0x74783367

    if-eq v1, v5, :cond_5

    const v5, 0x77767474

    if-eq v1, v5, :cond_5

    const v5, 0x73747070

    if-eq v1, v5, :cond_5

    const v5, 0x63363038

    if-ne v1, v5, :cond_3

    goto :goto_2

    .line 1091
    :cond_3
    const v5, 0x6d657474

    if-ne v1, v5, :cond_4

    .line 1092
    invoke-static {p0, v1, v2, p1, v6}, Landroidx/media3/extractor/mp4/BoxParser;->parseMetaDataSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIILandroidx/media3/extractor/mp4/BoxParser$StsdData;)V

    goto :goto_5

    .line 1093
    :cond_4
    const v5, 0x63616d6d

    if-ne v1, v5, :cond_8

    .line 1094
    new-instance v5, Landroidx/media3/common/Format$Builder;

    invoke-direct {v5}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 1096
    invoke-virtual {v5, p1}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 1097
    const-string v7, "application/x-camera-motion"

    invoke-virtual {v5, v7}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v5

    .line 1098
    invoke-virtual {v5}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v5

    iput-object v5, v6, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    goto :goto_5

    .line 1089
    :cond_5
    :goto_2
    move-object v0, p0

    move v4, p1

    move-object v5, p3

    invoke-static/range {v0 .. v6}, Landroidx/media3/extractor/mp4/BoxParser;->parseTextSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIILjava/lang/String;Landroidx/media3/extractor/mp4/BoxParser$StsdData;)V

    goto :goto_5

    .line 1073
    :cond_6
    :goto_3
    move-object v0, p0

    move v4, p1

    move-object v5, p3

    move-object v7, p4

    move v9, v8

    move-object v8, v6

    move/from16 v6, p5

    .end local v6    # "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .local v8, "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .local v9, "i":I
    invoke-static/range {v0 .. v9}, Landroidx/media3/extractor/mp4/BoxParser;->parseAudioSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIILjava/lang/String;ZLandroidx/media3/common/DrmInitData;Landroidx/media3/extractor/mp4/BoxParser$StsdData;I)V

    move-object v6, v8

    move v8, v9

    .end local v9    # "i":I
    .restart local v6    # "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .local v8, "i":I
    goto :goto_5

    .line 1037
    :cond_7
    :goto_4
    move-object v0, p0

    move v4, p1

    move v5, p2

    move-object v7, v6

    move-object v6, p4

    .end local v6    # "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .local v7, "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    invoke-static/range {v0 .. v8}, Landroidx/media3/extractor/mp4/BoxParser;->parseVideoSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIIILandroidx/media3/common/DrmInitData;Landroidx/media3/extractor/mp4/BoxParser$StsdData;I)V

    move-object v6, v7

    .line 1100
    .end local v7    # "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .restart local v6    # "out":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    :cond_8
    :goto_5
    add-int v4, v2, v3

    invoke-virtual {p0, v4}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1015
    .end local v1    # "childAtomType":I
    .end local v2    # "childStartPosition":I
    .end local v3    # "childAtomSize":I
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 1102
    .end local v8    # "i":I
    :cond_9
    return-object v6
.end method

.method private static parseTextSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIILjava/lang/String;Landroidx/media3/extractor/mp4/BoxParser$StsdData;)V
    .locals 7
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "atomSize"    # I
    .param p4, "trackId"    # I
    .param p5, "language"    # Ljava/lang/String;
    .param p6, "out"    # Landroidx/media3/extractor/mp4/BoxParser$StsdData;

    .line 1113
    add-int/lit8 v0, p2, 0x8

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1116
    const/4 v0, 0x0

    .line 1117
    .local v0, "initializationData":Lcom/google/common/collect/ImmutableList;, "Lcom/google/common/collect/ImmutableList<[B>;"
    const-wide v1, 0x7fffffffffffffffL

    .line 1120
    .local v1, "subsampleOffsetUs":J
    const v3, 0x54544d4c

    if-ne p1, v3, :cond_0

    .line 1121
    const-string v3, "application/ttml+xml"

    .local v3, "mimeType":Ljava/lang/String;
    goto :goto_0

    .line 1122
    .end local v3    # "mimeType":Ljava/lang/String;
    :cond_0
    const v3, 0x74783367

    if-ne p1, v3, :cond_1

    .line 1123
    const-string v3, "application/x-quicktime-tx3g"

    .line 1124
    .restart local v3    # "mimeType":Ljava/lang/String;
    add-int/lit8 v4, p3, -0x8

    add-int/lit8 v4, v4, -0x8

    .line 1125
    .local v4, "sampleDescriptionLength":I
    new-array v5, v4, [B

    .line 1126
    .local v5, "sampleDescriptionData":[B
    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6, v4}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1127
    invoke-static {v5}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 1128
    .end local v4    # "sampleDescriptionLength":I
    .end local v5    # "sampleDescriptionData":[B
    goto :goto_0

    .end local v3    # "mimeType":Ljava/lang/String;
    :cond_1
    const v3, 0x77767474

    if-ne p1, v3, :cond_2

    .line 1129
    const-string v3, "application/x-mp4-vtt"

    .restart local v3    # "mimeType":Ljava/lang/String;
    goto :goto_0

    .line 1130
    .end local v3    # "mimeType":Ljava/lang/String;
    :cond_2
    const v3, 0x73747070

    if-ne p1, v3, :cond_3

    .line 1131
    const-string v3, "application/ttml+xml"

    .line 1132
    .restart local v3    # "mimeType":Ljava/lang/String;
    const-wide/16 v1, 0x0

    goto :goto_0

    .line 1133
    .end local v3    # "mimeType":Ljava/lang/String;
    :cond_3
    const v3, 0x63363038

    if-ne p1, v3, :cond_4

    .line 1135
    const-string v3, "application/x-mp4-cea-608"

    .line 1136
    .restart local v3    # "mimeType":Ljava/lang/String;
    const/4 v4, 0x1

    iput v4, p6, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->requiredSampleTransformation:I

    .line 1142
    :goto_0
    new-instance v4, Landroidx/media3/common/Format$Builder;

    invoke-direct {v4}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 1144
    invoke-virtual {v4, p4}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v4

    .line 1145
    invoke-virtual {v4, v3}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v4

    .line 1146
    invoke-virtual {v4, p5}, Landroidx/media3/common/Format$Builder;->setLanguage(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v4

    .line 1147
    invoke-virtual {v4, v1, v2}, Landroidx/media3/common/Format$Builder;->setSubsampleOffsetUs(J)Landroidx/media3/common/Format$Builder;

    move-result-object v4

    .line 1148
    invoke-virtual {v4, v0}, Landroidx/media3/common/Format$Builder;->setInitializationData(Ljava/util/List;)Landroidx/media3/common/Format$Builder;

    move-result-object v4

    .line 1149
    invoke-virtual {v4}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v4

    iput-object v4, p6, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    .line 1150
    return-void

    .line 1139
    .end local v3    # "mimeType":Ljava/lang/String;
    :cond_4
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3}, Ljava/lang/IllegalStateException;-><init>()V

    throw v3
.end method

.method private static parseTkhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/mp4/BoxParser$TkhdData;
    .locals 15
    .param p0, "tkhd"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 870
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 871
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 872
    .local v1, "fullAtom":I
    invoke-static {v1}, Landroidx/media3/extractor/mp4/BoxParser;->parseFullBoxVersion(I)I

    move-result v2

    .line 874
    .local v2, "version":I
    const/16 v3, 0x10

    if-nez v2, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {p0, v4}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 875
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 877
    .local v4, "trackId":I
    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 878
    const/4 v6, 0x1

    .line 879
    .local v6, "durationUnknown":Z
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v7

    .line 880
    .local v7, "durationPosition":I
    if-nez v2, :cond_1

    move v0, v5

    .line 881
    .local v0, "durationByteCount":I
    :cond_1
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v0, :cond_3

    .line 882
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getData()[B

    move-result-object v9

    add-int v10, v7, v8

    aget-byte v9, v9, v10

    const/4 v10, -0x1

    if-eq v9, v10, :cond_2

    .line 883
    const/4 v6, 0x0

    .line 884
    goto :goto_2

    .line 881
    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 888
    .end local v8    # "i":I
    :cond_3
    :goto_2
    if-eqz v6, :cond_4

    .line 889
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 890
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .local v8, "duration":J
    goto :goto_4

    .line 892
    .end local v8    # "duration":J
    :cond_4
    if-nez v2, :cond_5

    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v8

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedLongToLong()J

    move-result-wide v8

    .line 893
    .restart local v8    # "duration":J
    :goto_3
    const-wide/16 v10, 0x0

    cmp-long v10, v8, v10

    if-nez v10, :cond_6

    .line 896
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    .line 900
    :cond_6
    :goto_4
    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 901
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 902
    .local v3, "a00":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v10

    .line 903
    .local v10, "a01":I
    invoke-virtual {p0, v5}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 904
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 905
    .local v5, "a10":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 908
    .local v11, "a11":I
    const/high16 v12, 0x10000

    .line 909
    .local v12, "fixedOne":I
    if-nez v3, :cond_7

    if-ne v10, v12, :cond_7

    neg-int v13, v12

    if-ne v5, v13, :cond_7

    if-nez v11, :cond_7

    .line 910
    const/16 v13, 0x5a

    .local v13, "rotationDegrees":I
    goto :goto_5

    .line 911
    .end local v13    # "rotationDegrees":I
    :cond_7
    if-nez v3, :cond_8

    neg-int v13, v12

    if-ne v10, v13, :cond_8

    if-ne v5, v12, :cond_8

    if-nez v11, :cond_8

    .line 912
    const/16 v13, 0x10e

    .restart local v13    # "rotationDegrees":I
    goto :goto_5

    .line 913
    .end local v13    # "rotationDegrees":I
    :cond_8
    neg-int v13, v12

    if-ne v3, v13, :cond_9

    if-nez v10, :cond_9

    if-nez v5, :cond_9

    neg-int v13, v12

    if-ne v11, v13, :cond_9

    .line 914
    const/16 v13, 0xb4

    .restart local v13    # "rotationDegrees":I
    goto :goto_5

    .line 917
    .end local v13    # "rotationDegrees":I
    :cond_9
    const/4 v13, 0x0

    .line 920
    .restart local v13    # "rotationDegrees":I
    :goto_5
    new-instance v14, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;

    invoke-direct {v14, v4, v8, v9, v13}, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;-><init>(IJI)V

    return-object v14
.end method

.method public static parseTrak(Landroidx/media3/container/Mp4Box$ContainerBox;Landroidx/media3/container/Mp4Box$LeafBox;JLandroidx/media3/common/DrmInitData;ZZ)Landroidx/media3/extractor/mp4/Track;
    .locals 32
    .param p0, "trak"    # Landroidx/media3/container/Mp4Box$ContainerBox;
    .param p1, "mvhd"    # Landroidx/media3/container/Mp4Box$LeafBox;
    .param p2, "duration"    # J
    .param p4, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p5, "ignoreEditLists"    # Z
    .param p6, "isQuickTime"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 330
    move-object/from16 v0, p0

    const v1, 0x6d646961

    invoke-virtual {v0, v1}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v1

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 332
    .local v1, "mdia":Landroidx/media3/container/Mp4Box$ContainerBox;
    nop

    .line 333
    const v2, 0x68646c72    # 4.3148E24f

    invoke-virtual {v1, v2}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/container/Mp4Box$LeafBox;

    iget-object v2, v2, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser;->parseHdlr(Landroidx/media3/common/util/ParsableByteArray;)I

    move-result v2

    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser;->getTrackTypeForHdlr(I)I

    move-result v5

    .line 334
    .local v5, "trackType":I
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v5, v2, :cond_0

    .line 335
    return-object v3

    .line 338
    :cond_0
    const v2, 0x746b6864

    invoke-virtual {v0, v2}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/container/Mp4Box$LeafBox;

    iget-object v2, v2, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser;->parseTkhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/mp4/BoxParser$TkhdData;

    move-result-object v2

    .line 339
    .local v2, "tkhdData":Landroidx/media3/extractor/mp4/BoxParser$TkhdData;
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, p2, v6

    if-nez v4, :cond_1

    .line 340
    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->access$000(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)J

    move-result-wide v8

    move-wide v10, v8

    .end local p2    # "duration":J
    .local v8, "duration":J
    goto :goto_0

    .line 339
    .end local v8    # "duration":J
    .restart local p2    # "duration":J
    :cond_1
    move-wide/from16 v10, p2

    .line 342
    .end local p2    # "duration":J
    .local v10, "duration":J
    :goto_0
    move-object/from16 v4, p1

    iget-object v8, v4, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-static {v8}, Landroidx/media3/extractor/mp4/BoxParser;->parseMvhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/container/Mp4TimestampData;

    move-result-object v8

    iget-wide v14, v8, Landroidx/media3/container/Mp4TimestampData;->timescale:J

    .line 344
    .local v14, "movieTimescale":J
    cmp-long v6, v10, v6

    if-nez v6, :cond_2

    .line 345
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v20, v10

    move-wide v10, v6

    .local v6, "durationUs":J
    goto :goto_1

    .line 347
    .end local v6    # "durationUs":J
    :cond_2
    const-wide/32 v12, 0xf4240

    invoke-static/range {v10 .. v15}, Landroidx/media3/common/util/Util;->scaleLargeTimestamp(JJJ)J

    move-result-wide v6

    move-wide/from16 v20, v10

    move-wide v10, v6

    .line 349
    .local v10, "durationUs":J
    .local v20, "duration":J
    :goto_1
    nop

    .line 351
    const v6, 0x6d696e66

    invoke-virtual {v1, v6}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v6

    invoke-static {v6}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 352
    const v7, 0x7374626c

    invoke-virtual {v6, v7}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v6

    .line 350
    invoke-static {v6}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 354
    .local v6, "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    const v7, 0x6d646864

    invoke-virtual {v1, v7}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v7

    invoke-static {v7}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/container/Mp4Box$LeafBox;

    iget-object v7, v7, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    invoke-static {v7}, Landroidx/media3/extractor/mp4/BoxParser;->parseMdhd(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/mp4/BoxParser$MdhdData;

    move-result-object v22

    .line 355
    .local v22, "mdhdData":Landroidx/media3/extractor/mp4/BoxParser$MdhdData;
    const v7, 0x73747364

    invoke-virtual {v6, v7}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v7

    .line 356
    .local v7, "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    if-eqz v7, :cond_5

    .line 360
    iget-object v8, v7, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 363
    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->access$100(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I

    move-result v24

    .line 364
    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->access$200(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I

    move-result v25

    .line 365
    invoke-static/range {v22 .. v22}, Landroidx/media3/extractor/mp4/BoxParser$MdhdData;->access$300(Landroidx/media3/extractor/mp4/BoxParser$MdhdData;)Ljava/lang/String;

    move-result-object v26

    .line 361
    move-object/from16 v27, p4

    move/from16 v28, p6

    move-object/from16 v23, v8

    invoke-static/range {v23 .. v28}, Landroidx/media3/extractor/mp4/BoxParser;->parseStsd(Landroidx/media3/common/util/ParsableByteArray;IILjava/lang/String;Landroidx/media3/common/DrmInitData;Z)Landroidx/media3/extractor/mp4/BoxParser$StsdData;

    move-result-object v8

    .line 368
    .local v8, "stsdData":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    const/4 v9, 0x0

    .line 369
    .local v9, "editListDurations":[J
    const/4 v12, 0x0

    .line 370
    .local v12, "editListMediaTimes":[J
    if-nez p5, :cond_3

    .line 371
    const v13, 0x65647473

    invoke-virtual {v0, v13}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v13

    .line 372
    .local v13, "edtsAtom":Landroidx/media3/container/Mp4Box$ContainerBox;
    if-eqz v13, :cond_3

    .line 373
    invoke-static {v13}, Landroidx/media3/extractor/mp4/BoxParser;->parseEdts(Landroidx/media3/container/Mp4Box$ContainerBox;)Landroid/util/Pair;

    move-result-object v3

    .line 374
    .local v3, "edtsData":Landroid/util/Pair;, "Landroid/util/Pair<[J[J>;"
    if-eqz v3, :cond_3

    .line 375
    iget-object v0, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, [J

    .line 376
    iget-object v0, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v12, v0

    check-cast v12, [J

    move-object/from16 v18, v9

    move-object/from16 v19, v12

    goto :goto_2

    .line 380
    .end local v3    # "edtsData":Landroid/util/Pair;, "Landroid/util/Pair<[J[J>;"
    .end local v13    # "edtsAtom":Landroidx/media3/container/Mp4Box$ContainerBox;
    :cond_3
    move-object/from16 v18, v9

    move-object/from16 v19, v12

    .end local v9    # "editListDurations":[J
    .end local v12    # "editListMediaTimes":[J
    .local v18, "editListDurations":[J
    .local v19, "editListMediaTimes":[J
    :goto_2
    iget-object v0, v8, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    if-nez v0, :cond_4

    .line 381
    move-object v0, v6

    move-object/from16 v23, v7

    move-object/from16 v24, v8

    const/4 v3, 0x0

    goto :goto_3

    .line 382
    :cond_4
    new-instance v3, Landroidx/media3/extractor/mp4/Track;

    .line 383
    invoke-static {v2}, Landroidx/media3/extractor/mp4/BoxParser$TkhdData;->access$100(Landroidx/media3/extractor/mp4/BoxParser$TkhdData;)I

    move-result v4

    .line 385
    move-object v0, v6

    move-object v9, v7

    .end local v6    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .end local v7    # "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v0, "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .local v9, "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    invoke-static/range {v22 .. v22}, Landroidx/media3/extractor/mp4/BoxParser$MdhdData;->access$400(Landroidx/media3/extractor/mp4/BoxParser$MdhdData;)J

    move-result-wide v6

    .line 388
    invoke-static/range {v22 .. v22}, Landroidx/media3/extractor/mp4/BoxParser$MdhdData;->access$500(Landroidx/media3/extractor/mp4/BoxParser$MdhdData;)J

    move-result-wide v12

    move-wide v15, v14

    .end local v14    # "movieTimescale":J
    .local v15, "movieTimescale":J
    iget-object v14, v8, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    move-wide/from16 v16, v15

    .end local v15    # "movieTimescale":J
    .local v16, "movieTimescale":J
    iget v15, v8, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->requiredSampleTransformation:I

    move-object/from16 p2, v0

    .end local v0    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .local p2, "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    iget-object v0, v8, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->trackEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    move-object/from16 v23, v0

    iget v0, v8, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->nalUnitLengthFieldLength:I

    move-object/from16 v24, v8

    move/from16 v29, v0

    move-object/from16 v0, p2

    move-wide/from16 v30, v16

    move/from16 v17, v29

    move-object/from16 v16, v23

    move-object/from16 v23, v9

    move-wide/from16 v8, v30

    .end local v9    # "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v16    # "movieTimescale":J
    .end local p2    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .restart local v0    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .local v8, "movieTimescale":J
    .local v23, "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    .local v24, "stsdData":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    invoke-direct/range {v3 .. v19}, Landroidx/media3/extractor/mp4/Track;-><init>(IIJJJJLandroidx/media3/common/Format;I[Landroidx/media3/extractor/mp4/TrackEncryptionBox;I[J[J)V

    move-wide v14, v8

    .line 380
    .end local v8    # "movieTimescale":J
    .restart local v14    # "movieTimescale":J
    :goto_3
    return-object v3

    .line 357
    .end local v0    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .end local v18    # "editListDurations":[J
    .end local v19    # "editListMediaTimes":[J
    .end local v23    # "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    .end local v24    # "stsdData":Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .restart local v6    # "stbl":Landroidx/media3/container/Mp4Box$ContainerBox;
    .restart local v7    # "stsd":Landroidx/media3/container/Mp4Box$LeafBox;
    :cond_5
    const-string v3, "Malformed sample table (stbl) missing sample description (stsd)"

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroidx/media3/common/ParserException;->createForMalformedContainer(Ljava/lang/String;Ljava/lang/Throwable;)Landroidx/media3/common/ParserException;

    move-result-object v3

    throw v3
.end method

.method public static parseTraks(Landroidx/media3/container/Mp4Box$ContainerBox;Landroidx/media3/extractor/GaplessInfoHolder;JLandroidx/media3/common/DrmInitData;ZZLcom/google/common/base/Function;)Ljava/util/List;
    .locals 10
    .param p0, "moov"    # Landroidx/media3/container/Mp4Box$ContainerBox;
    .param p1, "gaplessInfoHolder"    # Landroidx/media3/extractor/GaplessInfoHolder;
    .param p2, "duration"    # J
    .param p4, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p5, "ignoreEditLists"    # Z
    .param p6, "isQuickTime"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/container/Mp4Box$ContainerBox;",
            "Landroidx/media3/extractor/GaplessInfoHolder;",
            "J",
            "Landroidx/media3/common/DrmInitData;",
            "ZZ",
            "Lcom/google/common/base/Function<",
            "Landroidx/media3/extractor/mp4/Track;",
            "Landroidx/media3/extractor/mp4/Track;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/media3/extractor/mp4/TrackSampleTable;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 143
    .local p7, "modifyTrackFunction":Lcom/google/common/base/Function;, "Lcom/google/common/base/Function<Landroidx/media3/extractor/mp4/Track;Landroidx/media3/extractor/mp4/Track;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 144
    .local v0, "trackSampleTables":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/extractor/mp4/TrackSampleTable;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Landroidx/media3/container/Mp4Box$ContainerBox;->containerChildren:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 145
    iget-object v2, p0, Landroidx/media3/container/Mp4Box$ContainerBox;->containerChildren:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 146
    .local v3, "atom":Landroidx/media3/container/Mp4Box$ContainerBox;
    iget v2, v3, Landroidx/media3/container/Mp4Box$ContainerBox;->type:I

    const v4, 0x7472616b

    if-eq v2, v4, :cond_0

    .line 147
    move-object/from16 v4, p7

    goto :goto_1

    .line 150
    :cond_0
    nop

    .line 154
    const v2, 0x6d766864

    invoke-virtual {p0, v2}, Landroidx/media3/container/Mp4Box$ContainerBox;->getLeafBoxOfType(I)Landroidx/media3/container/Mp4Box$LeafBox;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroidx/media3/container/Mp4Box$LeafBox;

    .line 152
    move-wide v5, p2

    move-object v7, p4

    move v8, p5

    move/from16 v9, p6

    invoke-static/range {v3 .. v9}, Landroidx/media3/extractor/mp4/BoxParser;->parseTrak(Landroidx/media3/container/Mp4Box$ContainerBox;Landroidx/media3/container/Mp4Box$LeafBox;JLandroidx/media3/common/DrmInitData;ZZ)Landroidx/media3/extractor/mp4/Track;

    move-result-object v2

    .line 151
    move-object/from16 v4, p7

    invoke-interface {v4, v2}, Lcom/google/common/base/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/extractor/mp4/Track;

    .line 159
    .local v2, "track":Landroidx/media3/extractor/mp4/Track;
    if-nez v2, :cond_1

    .line 160
    goto :goto_1

    .line 162
    :cond_1
    nop

    .line 165
    const v5, 0x6d646961

    invoke-virtual {v3, v5}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v5

    invoke-static {v5}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 166
    const v6, 0x6d696e66

    invoke-virtual {v5, v6}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v5

    .line 164
    invoke-static {v5}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 167
    const v6, 0x7374626c

    invoke-virtual {v5, v6}, Landroidx/media3/container/Mp4Box$ContainerBox;->getContainerBoxOfType(I)Landroidx/media3/container/Mp4Box$ContainerBox;

    move-result-object v5

    .line 163
    invoke-static {v5}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/container/Mp4Box$ContainerBox;

    .line 168
    .local v5, "stblAtom":Landroidx/media3/container/Mp4Box$ContainerBox;
    invoke-static {v2, v5, p1}, Landroidx/media3/extractor/mp4/BoxParser;->parseStbl(Landroidx/media3/extractor/mp4/Track;Landroidx/media3/container/Mp4Box$ContainerBox;Landroidx/media3/extractor/GaplessInfoHolder;)Landroidx/media3/extractor/mp4/TrackSampleTable;

    move-result-object v6

    .line 169
    .local v6, "trackSampleTable":Landroidx/media3/extractor/mp4/TrackSampleTable;
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    .end local v2    # "track":Landroidx/media3/extractor/mp4/Track;
    .end local v3    # "atom":Landroidx/media3/container/Mp4Box$ContainerBox;
    .end local v5    # "stblAtom":Landroidx/media3/container/Mp4Box$ContainerBox;
    .end local v6    # "trackSampleTable":Landroidx/media3/extractor/mp4/TrackSampleTable;
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move-object/from16 v4, p7

    .line 171
    .end local v1    # "i":I
    return-object v0
.end method

.method public static parseUdta(Landroidx/media3/container/Mp4Box$LeafBox;)Landroidx/media3/common/Metadata;
    .locals 7
    .param p0, "udtaBox"    # Landroidx/media3/container/Mp4Box$LeafBox;

    .line 181
    iget-object v0, p0, Landroidx/media3/container/Mp4Box$LeafBox;->data:Landroidx/media3/common/util/ParsableByteArray;

    .line 182
    .local v0, "udtaData":Landroidx/media3/common/util/ParsableByteArray;
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 183
    new-instance v2, Landroidx/media3/common/Metadata;

    const/4 v3, 0x0

    new-array v3, v3, [Landroidx/media3/common/Metadata$Entry;

    invoke-direct {v2, v3}, Landroidx/media3/common/Metadata;-><init>([Landroidx/media3/common/Metadata$Entry;)V

    .line 184
    .local v2, "metadata":Landroidx/media3/common/Metadata;
    :goto_0
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->bytesLeft()I

    move-result v3

    if-lt v3, v1, :cond_3

    .line 185
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v3

    .line 186
    .local v3, "atomPosition":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v4

    .line 187
    .local v4, "atomSize":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v5

    .line 188
    .local v5, "atomType":I
    const v6, 0x6d657461

    if-ne v5, v6, :cond_0

    .line 189
    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 190
    add-int v6, v3, v4

    .line 191
    invoke-static {v0, v6}, Landroidx/media3/extractor/mp4/BoxParser;->parseUdtaMeta(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/common/Metadata;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroidx/media3/common/Metadata;->copyWithAppendedEntriesFrom(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Metadata;

    move-result-object v2

    goto :goto_1

    .line 192
    :cond_0
    const v6, 0x736d7461

    if-ne v5, v6, :cond_1

    .line 193
    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 194
    add-int v6, v3, v4

    .line 196
    invoke-static {v0, v6}, Landroidx/media3/extractor/mp4/SmtaAtomUtil;->parseSmta(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/common/Metadata;

    move-result-object v6

    .line 195
    invoke-virtual {v2, v6}, Landroidx/media3/common/Metadata;->copyWithAppendedEntriesFrom(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Metadata;

    move-result-object v2

    goto :goto_1

    .line 197
    :cond_1
    const v6, -0x56878686

    if-ne v5, v6, :cond_2

    .line 198
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseXyz(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/common/Metadata;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroidx/media3/common/Metadata;->copyWithAppendedEntriesFrom(Landroidx/media3/common/Metadata;)Landroidx/media3/common/Metadata;

    move-result-object v2

    .line 200
    :cond_2
    :goto_1
    add-int v6, v3, v4

    invoke-virtual {v0, v6}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 201
    .end local v3    # "atomPosition":I
    .end local v4    # "atomSize":I
    .end local v5    # "atomType":I
    goto :goto_0

    .line 202
    :cond_3
    return-object v2
.end method

.method private static parseUdtaMeta(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/common/Metadata;
    .locals 4
    .param p0, "meta"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "limit"    # I

    .line 814
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 815
    invoke-static {p0}, Landroidx/media3/extractor/mp4/BoxParser;->maybeSkipRemainingMetaBoxHeaderBytes(Landroidx/media3/common/util/ParsableByteArray;)V

    .line 816
    :goto_0
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    if-ge v0, p1, :cond_1

    .line 817
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 818
    .local v0, "atomPosition":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v1

    .line 819
    .local v1, "atomSize":I
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 820
    .local v2, "atomType":I
    const v3, 0x696c7374

    if-ne v2, v3, :cond_0

    .line 821
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 822
    add-int v3, v0, v1

    invoke-static {p0, v3}, Landroidx/media3/extractor/mp4/BoxParser;->parseIlst(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/common/Metadata;

    move-result-object v3

    return-object v3

    .line 824
    :cond_0
    add-int v3, v0, v1

    invoke-virtual {p0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 825
    .end local v0    # "atomPosition":I
    .end local v1    # "atomSize":I
    .end local v2    # "atomType":I
    goto :goto_0

    .line 826
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method static parseVideoExtendedUsageBox(Landroidx/media3/common/util/ParsableByteArray;II)Landroidx/media3/extractor/mp4/BoxParser$VexuData;
    .locals 5
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "position"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 2137
    add-int/lit8 v0, p1, 0x8

    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2138
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v0

    .line 2139
    .local v0, "childPosition":I
    const/4 v1, 0x0

    .line 2140
    .local v1, "eyesData":Landroidx/media3/extractor/mp4/BoxParser$EyesData;
    :goto_0
    sub-int v2, v0, p1

    if-ge v2, p2, :cond_2

    .line 2141
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 2142
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 2143
    .local v2, "childAtomSize":I
    if-lez v2, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    const-string v4, "childAtomSize must be positive"

    invoke-static {v3, v4}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 2144
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v3

    .line 2145
    .local v3, "childAtomType":I
    const v4, 0x65796573

    if-ne v3, v4, :cond_1

    .line 2146
    invoke-static {p0, v0, v2}, Landroidx/media3/extractor/mp4/BoxParser;->parseStereoViewBox(Landroidx/media3/common/util/ParsableByteArray;II)Landroidx/media3/extractor/mp4/BoxParser$EyesData;

    move-result-object v1

    .line 2148
    :cond_1
    add-int/2addr v0, v2

    .line 2149
    .end local v2    # "childAtomSize":I
    .end local v3    # "childAtomType":I
    goto :goto_0

    .line 2150
    :cond_2
    if-nez v1, :cond_3

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    new-instance v2, Landroidx/media3/extractor/mp4/BoxParser$VexuData;

    invoke-direct {v2, v1}, Landroidx/media3/extractor/mp4/BoxParser$VexuData;-><init>(Landroidx/media3/extractor/mp4/BoxParser$EyesData;)V

    :goto_2
    return-object v2
.end method

.method private static parseVideoSampleEntry(Landroidx/media3/common/util/ParsableByteArray;IIIIILandroidx/media3/common/DrmInitData;Landroidx/media3/extractor/mp4/BoxParser$StsdData;I)V
    .locals 41
    .param p0, "parent"    # Landroidx/media3/common/util/ParsableByteArray;
    .param p1, "atomType"    # I
    .param p2, "position"    # I
    .param p3, "size"    # I
    .param p4, "trackId"    # I
    .param p5, "rotationDegrees"    # I
    .param p6, "drmInitData"    # Landroidx/media3/common/DrmInitData;
    .param p7, "out"    # Landroidx/media3/extractor/mp4/BoxParser$StsdData;
    .param p8, "entryIndex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/ParserException;
        }
    .end annotation

    .line 1165
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p6

    move-object/from16 v4, p7

    add-int/lit8 v5, v1, 0x8

    add-int/lit8 v5, v5, 0x8

    invoke-virtual {v0, v5}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1167
    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1168
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v5

    .line 1169
    .local v5, "width":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v6

    .line 1170
    .local v6, "height":I
    const/4 v7, 0x0

    .line 1171
    .local v7, "pixelWidthHeightRatioFromPasp":Z
    const/high16 v8, 0x3f800000    # 1.0f

    .line 1173
    .local v8, "pixelWidthHeightRatio":F
    const/16 v9, 0x8

    .line 1174
    .local v9, "bitdepthLuma":I
    const/16 v10, 0x8

    .line 1175
    .local v10, "bitdepthChroma":I
    const/16 v11, 0x32

    invoke-virtual {v0, v11}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1177
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v11

    .line 1178
    .local v11, "childPosition":I
    const v12, 0x656e6376

    move/from16 v14, p1

    if-ne v14, v12, :cond_2

    .line 1180
    nop

    .line 1181
    invoke-static {v0, v1, v2}, Landroidx/media3/extractor/mp4/BoxParser;->parseSampleEntryEncryptionData(Landroidx/media3/common/util/ParsableByteArray;II)Landroid/util/Pair;

    move-result-object v12

    .line 1182
    .local v12, "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    if-eqz v12, :cond_1

    .line 1183
    iget-object v15, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 1185
    .end local p1    # "atomType":I
    .local v14, "atomType":I
    if-nez v3, :cond_0

    .line 1186
    const/4 v15, 0x0

    goto :goto_0

    .line 1187
    :cond_0
    iget-object v15, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    iget-object v15, v15, Landroidx/media3/extractor/mp4/TrackEncryptionBox;->schemeType:Ljava/lang/String;

    invoke-virtual {v3, v15}, Landroidx/media3/common/DrmInitData;->copyWithSchemeType(Ljava/lang/String;)Landroidx/media3/common/DrmInitData;

    move-result-object v15

    :goto_0
    nop

    .line 1188
    .end local p6    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .local v15, "drmInitData":Landroidx/media3/common/DrmInitData;
    iget-object v3, v4, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->trackEncryptionBoxes:[Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    iget-object v13, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Landroidx/media3/extractor/mp4/TrackEncryptionBox;

    aput-object v13, v3, p8

    goto :goto_1

    .line 1182
    .end local v14    # "atomType":I
    .end local v15    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p6    # "drmInitData":Landroidx/media3/common/DrmInitData;
    :cond_1
    move-object v15, v3

    .line 1190
    .end local p1    # "atomType":I
    .end local p6    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v14    # "atomType":I
    .restart local v15    # "drmInitData":Landroidx/media3/common/DrmInitData;
    :goto_1
    invoke-virtual {v0, v11}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    goto :goto_2

    .line 1178
    .end local v12    # "sampleEntryEncryptionData":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroidx/media3/extractor/mp4/TrackEncryptionBox;>;"
    .end local v14    # "atomType":I
    .end local v15    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .restart local p1    # "atomType":I
    .restart local p6    # "drmInitData":Landroidx/media3/common/DrmInitData;
    :cond_2
    move-object v15, v3

    .line 1197
    .end local p1    # "atomType":I
    .end local p6    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .restart local v14    # "atomType":I
    .restart local v15    # "drmInitData":Landroidx/media3/common/DrmInitData;
    :goto_2
    const/4 v3, 0x0

    .line 1198
    .local v3, "mimeType":Ljava/lang/String;
    const v12, 0x6d317620

    if-ne v14, v12, :cond_3

    .line 1199
    const-string/jumbo v3, "video/mpeg"

    goto :goto_3

    .line 1200
    :cond_3
    const v12, 0x48323633

    if-ne v14, v12, :cond_4

    .line 1201
    const-string/jumbo v3, "video/3gpp"

    .line 1204
    :cond_4
    :goto_3
    const/4 v12, 0x0

    .line 1205
    .local v12, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    const/4 v13, 0x0

    .line 1206
    .local v13, "codecs":Ljava/lang/String;
    const/16 v17, 0x0

    .line 1207
    .local v17, "projectionData":[B
    const/16 v18, -0x1

    .line 1208
    .local v18, "stereoMode":I
    const/16 v19, 0x0

    .line 1209
    .local v19, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    const/16 v20, -0x1

    .line 1210
    .local v20, "maxNumReorderSamples":I
    const/16 v21, 0x0

    .line 1213
    .local v21, "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    const/16 v22, -0x1

    .line 1214
    .local v22, "colorSpace":I
    const/16 v23, -0x1

    .line 1215
    .local v23, "colorRange":I
    const/16 v24, -0x1

    .line 1217
    .local v24, "colorTransfer":I
    const/16 v25, 0x0

    move/from16 p1, v7

    move/from16 v7, v18

    move/from16 v18, v20

    move/from16 v1, v22

    move/from16 v22, v6

    move-object/from16 v20, v17

    move/from16 v6, v24

    move-object/from16 v17, v15

    move-object/from16 v15, v21

    move/from16 v21, v8

    move/from16 v8, v23

    .line 1219
    .end local v23    # "colorRange":I
    .end local v24    # "colorTransfer":I
    .local v1, "colorSpace":I
    .local v6, "colorTransfer":I
    .local v7, "stereoMode":I
    .local v8, "colorRange":I
    .local v15, "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v17, "drmInitData":Landroidx/media3/common/DrmInitData;
    .local v18, "maxNumReorderSamples":I
    .local v20, "projectionData":[B
    .local v21, "pixelWidthHeightRatio":F
    .local v22, "height":I
    .local v25, "hdrStaticInfo":Ljava/nio/ByteBuffer;
    .local p1, "pixelWidthHeightRatioFromPasp":Z
    :goto_4
    move/from16 v23, v5

    .end local v5    # "width":I
    .local v23, "width":I
    sub-int v5, v11, p2

    if-ge v5, v2, :cond_3b

    .line 1220
    invoke-virtual {v0, v11}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1221
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v5

    .line 1222
    .local v5, "childStartPosition":I
    move/from16 p6, v11

    .end local v11    # "childPosition":I
    .local p6, "childPosition":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v11

    .line 1223
    .local v11, "childAtomSize":I
    if-nez v11, :cond_5

    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->getPosition()I

    move-result v24

    move-object/from16 v26, v13

    .end local v13    # "codecs":Ljava/lang/String;
    .local v26, "codecs":Ljava/lang/String;
    sub-int v13, v24, p2

    if-ne v13, v2, :cond_6

    .line 1225
    move-object/from16 v38, v3

    move/from16 v35, v7

    move/from16 v33, v8

    move/from16 v32, v9

    move/from16 v31, v10

    move-object/from16 v34, v12

    move/from16 v28, v14

    move-object/from16 v24, v15

    const/4 v4, 0x0

    goto/16 :goto_25

    .line 1223
    .end local v26    # "codecs":Ljava/lang/String;
    .restart local v13    # "codecs":Ljava/lang/String;
    :cond_5
    move-object/from16 v26, v13

    .line 1227
    .end local v13    # "codecs":Ljava/lang/String;
    .restart local v26    # "codecs":Ljava/lang/String;
    :cond_6
    if-lez v11, :cond_7

    const/4 v13, 0x1

    goto :goto_5

    :cond_7
    const/4 v13, 0x0

    :goto_5
    const/16 v27, 0x1

    const-string v2, "childAtomSize must be positive"

    invoke-static {v13, v2}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1228
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v2

    .line 1229
    .local v2, "childAtomType":I
    const v13, 0x61766343

    if-ne v2, v13, :cond_a

    .line 1230
    if-nez v3, :cond_8

    move/from16 v13, v27

    goto :goto_6

    :cond_8
    const/4 v13, 0x0

    :goto_6
    move/from16 v28, v14

    const/4 v14, 0x0

    .end local v14    # "atomType":I
    .local v28, "atomType":I
    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1231
    const-string/jumbo v3, "video/avc"

    .line 1232
    add-int/lit8 v13, v5, 0x8

    invoke-virtual {v0, v13}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1233
    invoke-static {v0}, Landroidx/media3/extractor/AvcConfig;->parse(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/AvcConfig;

    move-result-object v13

    .line 1234
    .local v13, "avcConfig":Landroidx/media3/extractor/AvcConfig;
    iget-object v12, v13, Landroidx/media3/extractor/AvcConfig;->initializationData:Ljava/util/List;

    .line 1235
    iget v14, v13, Landroidx/media3/extractor/AvcConfig;->nalUnitLengthFieldLength:I

    iput v14, v4, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->nalUnitLengthFieldLength:I

    .line 1236
    if-nez p1, :cond_9

    .line 1237
    iget v14, v13, Landroidx/media3/extractor/AvcConfig;->pixelWidthHeightRatio:F

    .end local v21    # "pixelWidthHeightRatio":F
    .local v14, "pixelWidthHeightRatio":F
    goto :goto_7

    .line 1236
    .end local v14    # "pixelWidthHeightRatio":F
    .restart local v21    # "pixelWidthHeightRatio":F
    :cond_9
    move/from16 v14, v21

    .line 1239
    .end local v21    # "pixelWidthHeightRatio":F
    .restart local v14    # "pixelWidthHeightRatio":F
    :goto_7
    move-object/from16 v24, v3

    .end local v3    # "mimeType":Ljava/lang/String;
    .local v24, "mimeType":Ljava/lang/String;
    iget-object v3, v13, Landroidx/media3/extractor/AvcConfig;->codecs:Ljava/lang/String;

    .line 1240
    .end local v26    # "codecs":Ljava/lang/String;
    .local v3, "codecs":Ljava/lang/String;
    move-object/from16 v21, v3

    .end local v3    # "codecs":Ljava/lang/String;
    .local v21, "codecs":Ljava/lang/String;
    iget v3, v13, Landroidx/media3/extractor/AvcConfig;->maxNumReorderFrames:I

    .line 1241
    .end local v18    # "maxNumReorderSamples":I
    .local v3, "maxNumReorderSamples":I
    iget v1, v13, Landroidx/media3/extractor/AvcConfig;->colorSpace:I

    .line 1242
    iget v8, v13, Landroidx/media3/extractor/AvcConfig;->colorRange:I

    .line 1243
    iget v6, v13, Landroidx/media3/extractor/AvcConfig;->colorTransfer:I

    .line 1244
    iget v9, v13, Landroidx/media3/extractor/AvcConfig;->bitdepthLuma:I

    .line 1245
    iget v10, v13, Landroidx/media3/extractor/AvcConfig;->bitdepthChroma:I

    .line 1246
    .end local v13    # "avcConfig":Landroidx/media3/extractor/AvcConfig;
    move/from16 v18, v3

    move/from16 v35, v7

    move-object/from16 v13, v21

    move-object/from16 v3, v24

    const/4 v4, 0x0

    move/from16 v7, p1

    move/from16 v21, v14

    goto/16 :goto_24

    .end local v24    # "mimeType":Ljava/lang/String;
    .end local v28    # "atomType":I
    .local v3, "mimeType":Ljava/lang/String;
    .local v14, "atomType":I
    .restart local v18    # "maxNumReorderSamples":I
    .local v21, "pixelWidthHeightRatio":F
    .restart local v26    # "codecs":Ljava/lang/String;
    :cond_a
    move/from16 v28, v14

    .end local v14    # "atomType":I
    .restart local v28    # "atomType":I
    const v13, 0x68766343

    if-ne v2, v13, :cond_e

    .line 1247
    if-nez v3, :cond_b

    move/from16 v13, v27

    goto :goto_8

    :cond_b
    const/4 v13, 0x0

    :goto_8
    const/4 v14, 0x0

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1248
    const-string/jumbo v3, "video/hevc"

    .line 1249
    add-int/lit8 v13, v5, 0x8

    invoke-virtual {v0, v13}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1250
    invoke-static {v0}, Landroidx/media3/extractor/HevcConfig;->parse(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/HevcConfig;

    move-result-object v13

    .line 1251
    .local v13, "hevcConfig":Landroidx/media3/extractor/HevcConfig;
    iget-object v12, v13, Landroidx/media3/extractor/HevcConfig;->initializationData:Ljava/util/List;

    .line 1252
    iget v14, v13, Landroidx/media3/extractor/HevcConfig;->nalUnitLengthFieldLength:I

    iput v14, v4, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->nalUnitLengthFieldLength:I

    .line 1253
    if-nez p1, :cond_c

    .line 1254
    iget v14, v13, Landroidx/media3/extractor/HevcConfig;->pixelWidthHeightRatio:F

    .end local v21    # "pixelWidthHeightRatio":F
    .local v14, "pixelWidthHeightRatio":F
    goto :goto_9

    .line 1253
    .end local v14    # "pixelWidthHeightRatio":F
    .restart local v21    # "pixelWidthHeightRatio":F
    :cond_c
    move/from16 v14, v21

    .line 1256
    .end local v21    # "pixelWidthHeightRatio":F
    .restart local v14    # "pixelWidthHeightRatio":F
    :goto_9
    move-object/from16 v24, v3

    .end local v3    # "mimeType":Ljava/lang/String;
    .restart local v24    # "mimeType":Ljava/lang/String;
    iget v3, v13, Landroidx/media3/extractor/HevcConfig;->maxNumReorderPics:I

    .line 1257
    .end local v18    # "maxNumReorderSamples":I
    .local v3, "maxNumReorderSamples":I
    move/from16 v18, v3

    .end local v3    # "maxNumReorderSamples":I
    .restart local v18    # "maxNumReorderSamples":I
    iget-object v3, v13, Landroidx/media3/extractor/HevcConfig;->codecs:Ljava/lang/String;

    .line 1258
    .end local v26    # "codecs":Ljava/lang/String;
    .local v3, "codecs":Ljava/lang/String;
    move-object/from16 v21, v3

    .end local v3    # "codecs":Ljava/lang/String;
    .local v21, "codecs":Ljava/lang/String;
    iget v3, v13, Landroidx/media3/extractor/HevcConfig;->stereoMode:I

    move-object/from16 v27, v12

    const/4 v12, -0x1

    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v27, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    if-eq v3, v12, :cond_d

    .line 1260
    iget v7, v13, Landroidx/media3/extractor/HevcConfig;->stereoMode:I

    .line 1262
    :cond_d
    iget v1, v13, Landroidx/media3/extractor/HevcConfig;->colorSpace:I

    .line 1263
    iget v3, v13, Landroidx/media3/extractor/HevcConfig;->colorRange:I

    .line 1264
    .end local v8    # "colorRange":I
    .local v3, "colorRange":I
    iget v6, v13, Landroidx/media3/extractor/HevcConfig;->colorTransfer:I

    .line 1265
    iget v8, v13, Landroidx/media3/extractor/HevcConfig;->bitdepthLuma:I

    .line 1266
    .end local v9    # "bitdepthLuma":I
    .local v8, "bitdepthLuma":I
    iget v9, v13, Landroidx/media3/extractor/HevcConfig;->bitdepthChroma:I

    .line 1267
    .end local v10    # "bitdepthChroma":I
    .local v9, "bitdepthChroma":I
    iget-object v10, v13, Landroidx/media3/extractor/HevcConfig;->vpsData:Landroidx/media3/container/NalUnitUtil$H265VpsData;

    .line 1268
    .end local v13    # "hevcConfig":Landroidx/media3/extractor/HevcConfig;
    .end local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v10, "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    move/from16 v35, v7

    move-object v15, v10

    move-object/from16 v13, v21

    move-object/from16 v12, v27

    const/4 v4, 0x0

    move/from16 v7, p1

    move v10, v9

    move/from16 v21, v14

    move v9, v8

    move v8, v3

    move-object/from16 v3, v24

    goto/16 :goto_24

    .end local v14    # "pixelWidthHeightRatio":F
    .end local v24    # "mimeType":Ljava/lang/String;
    .end local v27    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v3, "mimeType":Ljava/lang/String;
    .local v8, "colorRange":I
    .local v9, "bitdepthLuma":I
    .local v10, "bitdepthChroma":I
    .restart local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v21, "pixelWidthHeightRatio":F
    .restart local v26    # "codecs":Ljava/lang/String;
    :cond_e
    const v13, 0x6c687643

    if-ne v2, v13, :cond_1a

    .line 1270
    nop

    .line 1271
    const-string/jumbo v13, "video/hevc"

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 1270
    const-string v14, "lhvC must follow hvcC atom"

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1272
    if-eqz v15, :cond_f

    iget-object v13, v15, Landroidx/media3/container/NalUnitUtil$H265VpsData;->layerInfos:Lcom/google/common/collect/ImmutableList;

    .line 1273
    invoke-virtual {v13}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v13

    const/4 v14, 0x2

    if-lt v13, v14, :cond_f

    move/from16 v13, v27

    goto :goto_a

    :cond_f
    const/4 v13, 0x0

    .line 1272
    :goto_a
    const-string v14, "must have at least two layers"

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1275
    add-int/lit8 v13, v5, 0x8

    invoke-virtual {v0, v13}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1276
    invoke-static {v15}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroidx/media3/container/NalUnitUtil$H265VpsData;

    invoke-static {v0, v13}, Landroidx/media3/extractor/HevcConfig;->parseLayered(Landroidx/media3/common/util/ParsableByteArray;Landroidx/media3/container/NalUnitUtil$H265VpsData;)Landroidx/media3/extractor/HevcConfig;

    move-result-object v13

    .line 1277
    .local v13, "lhevcConfig":Landroidx/media3/extractor/HevcConfig;
    iget v14, v4, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->nalUnitLengthFieldLength:I

    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->nalUnitLengthFieldLength:I

    if-ne v14, v4, :cond_10

    move/from16 v4, v27

    goto :goto_b

    :cond_10
    const/4 v4, 0x0

    :goto_b
    const-string v14, "nalUnitLengthFieldLength must be same for both hvcC and lhvC atoms"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1283
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorSpace:I

    const/4 v14, -0x1

    if-eq v4, v14, :cond_12

    .line 1284
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorSpace:I

    if-ne v1, v4, :cond_11

    move/from16 v4, v27

    goto :goto_c

    :cond_11
    const/4 v4, 0x0

    :goto_c
    const-string v14, "colorSpace must be the same for both views"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1287
    :cond_12
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorRange:I

    const/4 v14, -0x1

    if-eq v4, v14, :cond_14

    .line 1288
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorRange:I

    if-ne v8, v4, :cond_13

    move/from16 v4, v27

    goto :goto_d

    :cond_13
    const/4 v4, 0x0

    :goto_d
    const-string v14, "colorRange must be the same for both views"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1291
    :cond_14
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorTransfer:I

    const/4 v14, -0x1

    if-eq v4, v14, :cond_16

    .line 1292
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->colorTransfer:I

    if-ne v6, v4, :cond_15

    move/from16 v4, v27

    goto :goto_e

    :cond_15
    const/4 v4, 0x0

    :goto_e
    const-string v14, "colorTransfer must be the same for both views"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1296
    :cond_16
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->bitdepthLuma:I

    if-ne v9, v4, :cond_17

    move/from16 v4, v27

    goto :goto_f

    :cond_17
    const/4 v4, 0x0

    :goto_f
    const-string v14, "bitdepthLuma must be the same for both views"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1299
    iget v4, v13, Landroidx/media3/extractor/HevcConfig;->bitdepthChroma:I

    if-ne v10, v4, :cond_18

    move/from16 v4, v27

    goto :goto_10

    :cond_18
    const/4 v4, 0x0

    :goto_10
    const-string v14, "bitdepthChroma must be the same for both views"

    invoke-static {v4, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1303
    const-string/jumbo v3, "video/mv-hevc"

    .line 1304
    if-eqz v12, :cond_19

    .line 1306
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->builder()Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v4

    .line 1307
    invoke-virtual {v4, v12}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v4

    iget-object v14, v13, Landroidx/media3/extractor/HevcConfig;->initializationData:Ljava/util/List;

    .line 1308
    invoke-virtual {v4, v14}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object v4

    .line 1309
    invoke-virtual {v4}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v12

    goto :goto_11

    .line 1311
    :cond_19
    const-string v4, "initializationData must be already set from hvcC atom"

    const/4 v14, 0x0

    invoke-static {v14, v4}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1314
    :goto_11
    iget-object v4, v13, Landroidx/media3/extractor/HevcConfig;->codecs:Ljava/lang/String;

    .line 1315
    .end local v13    # "lhevcConfig":Landroidx/media3/extractor/HevcConfig;
    .end local v26    # "codecs":Ljava/lang/String;
    .local v4, "codecs":Ljava/lang/String;
    move-object v13, v4

    move/from16 v35, v7

    const/4 v4, 0x0

    move/from16 v7, p1

    goto/16 :goto_24

    .end local v4    # "codecs":Ljava/lang/String;
    .restart local v26    # "codecs":Ljava/lang/String;
    :cond_1a
    const v4, 0x76657875

    if-ne v2, v4, :cond_1e

    .line 1316
    invoke-static {v0, v5, v11}, Landroidx/media3/extractor/mp4/BoxParser;->parseVideoExtendedUsageBox(Landroidx/media3/common/util/ParsableByteArray;II)Landroidx/media3/extractor/mp4/BoxParser$VexuData;

    move-result-object v4

    .line 1317
    .local v4, "vexuData":Landroidx/media3/extractor/mp4/BoxParser$VexuData;
    if-eqz v4, :cond_1d

    invoke-static {v4}, Landroidx/media3/extractor/mp4/BoxParser$VexuData;->access$600(Landroidx/media3/extractor/mp4/BoxParser$VexuData;)Landroidx/media3/extractor/mp4/BoxParser$EyesData;

    move-result-object v13

    if-eqz v13, :cond_1d

    .line 1318
    if-eqz v15, :cond_1b

    iget-object v13, v15, Landroidx/media3/container/NalUnitUtil$H265VpsData;->layerInfos:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v13}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v13

    const/4 v14, 0x2

    if-lt v13, v14, :cond_1b

    .line 1320
    nop

    .line 1321
    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/BoxParser$VexuData;->hasBothEyeViews()Z

    move-result v13

    .line 1320
    const-string v14, "both eye views must be marked as available"

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1326
    nop

    .line 1327
    invoke-static {v4}, Landroidx/media3/extractor/mp4/BoxParser$VexuData;->access$600(Landroidx/media3/extractor/mp4/BoxParser$VexuData;)Landroidx/media3/extractor/mp4/BoxParser$EyesData;

    move-result-object v13

    invoke-static {v13}, Landroidx/media3/extractor/mp4/BoxParser$EyesData;->access$700(Landroidx/media3/extractor/mp4/BoxParser$EyesData;)Landroidx/media3/extractor/mp4/BoxParser$StriData;

    move-result-object v13

    invoke-static {v13}, Landroidx/media3/extractor/mp4/BoxParser$StriData;->access$800(Landroidx/media3/extractor/mp4/BoxParser$StriData;)Z

    move-result v13

    xor-int/lit8 v13, v13, 0x1

    .line 1326
    const-string v14, "for MV-HEVC, eye_views_reversed must be set to false"

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    goto :goto_13

    .line 1329
    :cond_1b
    const/4 v14, -0x1

    if-ne v7, v14, :cond_1d

    .line 1331
    invoke-static {v4}, Landroidx/media3/extractor/mp4/BoxParser$VexuData;->access$600(Landroidx/media3/extractor/mp4/BoxParser$VexuData;)Landroidx/media3/extractor/mp4/BoxParser$EyesData;

    move-result-object v13

    invoke-static {v13}, Landroidx/media3/extractor/mp4/BoxParser$EyesData;->access$700(Landroidx/media3/extractor/mp4/BoxParser$EyesData;)Landroidx/media3/extractor/mp4/BoxParser$StriData;

    move-result-object v13

    invoke-static {v13}, Landroidx/media3/extractor/mp4/BoxParser$StriData;->access$800(Landroidx/media3/extractor/mp4/BoxParser$StriData;)Z

    move-result v13

    if-eqz v13, :cond_1c

    .line 1332
    const/4 v13, 0x5

    goto :goto_12

    .line 1333
    :cond_1c
    const/4 v13, 0x4

    :goto_12
    move v7, v13

    .line 1336
    .end local v4    # "vexuData":Landroidx/media3/extractor/mp4/BoxParser$VexuData;
    :cond_1d
    :goto_13
    move/from16 v35, v7

    move-object/from16 v13, v26

    const/4 v4, 0x0

    move/from16 v7, p1

    goto/16 :goto_24

    :cond_1e
    const v4, 0x64766343

    if-eq v2, v4, :cond_39

    const v4, 0x64767643

    if-ne v2, v4, :cond_1f

    move-object/from16 v38, v3

    move/from16 v35, v7

    move/from16 v33, v8

    move/from16 v32, v9

    move/from16 v31, v10

    move-object/from16 v34, v12

    move-object/from16 v24, v15

    const/4 v4, 0x0

    goto/16 :goto_22

    .line 1342
    :cond_1f
    const v4, 0x76706343

    if-ne v2, v4, :cond_25

    .line 1343
    if-nez v3, :cond_20

    move/from16 v14, v27

    goto :goto_14

    :cond_20
    const/4 v14, 0x0

    :goto_14
    const/4 v4, 0x0

    invoke-static {v14, v4}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1344
    const v4, 0x76703038

    const-string/jumbo v13, "video/x-vnd.on2.vp9"

    move/from16 v14, v28

    .end local v28    # "atomType":I
    .local v14, "atomType":I
    if-ne v14, v4, :cond_21

    const-string/jumbo v4, "video/x-vnd.on2.vp8"

    goto :goto_15

    :cond_21
    move-object v4, v13

    .line 1345
    .end local v3    # "mimeType":Ljava/lang/String;
    .local v4, "mimeType":Ljava/lang/String;
    :goto_15
    add-int/lit8 v3, v5, 0xc

    invoke-virtual {v0, v3}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1347
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    int-to-byte v3, v3

    .line 1348
    .local v3, "profile":B
    move/from16 v28, v14

    .end local v14    # "atomType":I
    .restart local v28    # "atomType":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v14

    int-to-byte v14, v14

    .line 1349
    .local v14, "level":B
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v29

    .line 1350
    .local v29, "byte3":I
    shr-int/lit8 v9, v29, 0x4

    .line 1351
    move v10, v9

    .line 1352
    shr-int/lit8 v31, v29, 0x1

    move/from16 v32, v10

    .end local v10    # "bitdepthChroma":I
    .local v32, "bitdepthChroma":I
    and-int/lit8 v10, v31, 0x7

    int-to-byte v10, v10

    .line 1353
    .local v10, "chromaSubsampling":B
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_22

    .line 1355
    int-to-byte v13, v9

    .line 1356
    invoke-static {v3, v14, v13, v10}, Landroidx/media3/common/util/CodecSpecificDataUtil;->buildVp9CodecPrivateInitializationData(BBBB)Lcom/google/common/collect/ImmutableList;

    move-result-object v12

    .line 1359
    :cond_22
    and-int/lit8 v13, v29, 0x1

    if-eqz v13, :cond_23

    move/from16 v13, v27

    goto :goto_16

    :cond_23
    const/4 v13, 0x0

    .line 1360
    .local v13, "fullRangeFlag":Z
    :goto_16
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v24

    .line 1361
    .local v24, "colorPrimaries":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v31

    .line 1362
    .local v31, "transferCharacteristics":I
    invoke-static/range {v24 .. v24}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v1

    .line 1363
    if-eqz v13, :cond_24

    goto :goto_17

    :cond_24
    const/16 v27, 0x2

    .line 1364
    .end local v8    # "colorRange":I
    .local v27, "colorRange":I
    :goto_17
    nop

    .line 1365
    invoke-static/range {v31 .. v31}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v3

    .line 1366
    .end local v6    # "colorTransfer":I
    .end local v10    # "chromaSubsampling":B
    .end local v13    # "fullRangeFlag":Z
    .end local v14    # "level":B
    .end local v24    # "colorPrimaries":I
    .end local v29    # "byte3":I
    .end local v31    # "transferCharacteristics":I
    .local v3, "colorTransfer":I
    move v6, v3

    move-object v3, v4

    move/from16 v35, v7

    move-object/from16 v13, v26

    move/from16 v8, v27

    move/from16 v10, v32

    const/4 v4, 0x0

    move/from16 v7, p1

    goto/16 :goto_24

    .end local v4    # "mimeType":Ljava/lang/String;
    .end local v27    # "colorRange":I
    .end local v32    # "bitdepthChroma":I
    .local v3, "mimeType":Ljava/lang/String;
    .restart local v6    # "colorTransfer":I
    .restart local v8    # "colorRange":I
    .local v10, "bitdepthChroma":I
    :cond_25
    const v4, 0x61763143

    if-ne v2, v4, :cond_26

    .line 1367
    const-string/jumbo v3, "video/av01"

    .line 1369
    add-int/lit8 v4, v11, -0x8

    .line 1370
    .local v4, "childAtomBodySize":I
    new-array v13, v4, [B

    .line 1371
    .local v13, "initializationDataChunk":[B
    const/4 v14, 0x0

    invoke-virtual {v0, v13, v14, v4}, Landroidx/media3/common/util/ParsableByteArray;->readBytes([BII)V

    .line 1372
    invoke-static {v13}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v12

    .line 1374
    add-int/lit8 v14, v5, 0x8

    invoke-virtual {v0, v14}, Landroidx/media3/common/util/ParsableByteArray;->setPosition(I)V

    .line 1375
    invoke-static {v0}, Landroidx/media3/extractor/mp4/BoxParser;->parseAv1c(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/common/ColorInfo;

    move-result-object v14

    .line 1377
    .local v14, "colorInfo":Landroidx/media3/common/ColorInfo;
    iget v9, v14, Landroidx/media3/common/ColorInfo;->lumaBitdepth:I

    .line 1378
    iget v10, v14, Landroidx/media3/common/ColorInfo;->chromaBitdepth:I

    .line 1379
    iget v1, v14, Landroidx/media3/common/ColorInfo;->colorSpace:I

    .line 1380
    iget v8, v14, Landroidx/media3/common/ColorInfo;->colorRange:I

    .line 1381
    iget v4, v14, Landroidx/media3/common/ColorInfo;->colorTransfer:I

    .line 1382
    .end local v6    # "colorTransfer":I
    .end local v13    # "initializationDataChunk":[B
    .end local v14    # "colorInfo":Landroidx/media3/common/ColorInfo;
    .local v4, "colorTransfer":I
    move v6, v4

    move/from16 v35, v7

    move-object/from16 v13, v26

    const/4 v4, 0x0

    move/from16 v7, p1

    goto/16 :goto_24

    .end local v4    # "colorTransfer":I
    .restart local v6    # "colorTransfer":I
    :cond_26
    const/4 v14, 0x0

    const v4, 0x636c6c69

    if-ne v2, v4, :cond_28

    .line 1383
    if-nez v25, :cond_27

    .line 1384
    invoke-static {}, Landroidx/media3/extractor/mp4/BoxParser;->allocateHdrStaticInfo()Ljava/nio/ByteBuffer;

    move-result-object v25

    move-object/from16 v4, v25

    goto :goto_18

    .line 1383
    :cond_27
    move-object/from16 v4, v25

    .line 1388
    .end local v25    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    .local v4, "hdrStaticInfo":Ljava/nio/ByteBuffer;
    :goto_18
    const/16 v13, 0x15

    invoke-virtual {v4, v13}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1389
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v13

    invoke-virtual {v4, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1390
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v13

    invoke-virtual {v4, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v25, v4

    move/from16 v35, v7

    move-object/from16 v13, v26

    const/4 v4, 0x0

    move/from16 v7, p1

    goto/16 :goto_24

    .line 1391
    .end local v4    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    .restart local v25    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    :cond_28
    const v4, 0x6d646376

    if-ne v2, v4, :cond_2a

    .line 1392
    if-nez v25, :cond_29

    .line 1393
    invoke-static {}, Landroidx/media3/extractor/mp4/BoxParser;->allocateHdrStaticInfo()Ljava/nio/ByteBuffer;

    move-result-object v25

    move-object/from16 v4, v25

    goto :goto_19

    .line 1392
    :cond_29
    move-object/from16 v4, v25

    .line 1397
    .end local v25    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    .restart local v4    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    :goto_19
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v13

    .line 1398
    .local v13, "displayPrimariesGX":S
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v14

    .line 1399
    .local v14, "displayPrimariesGY":S
    move-object/from16 v24, v15

    .end local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v24, "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v15

    .line 1400
    .local v15, "displayPrimariesBX":S
    move/from16 v31, v10

    .end local v10    # "bitdepthChroma":I
    .local v31, "bitdepthChroma":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v10

    .line 1401
    .local v10, "displayPrimariesBY":S
    move/from16 v32, v9

    .end local v9    # "bitdepthLuma":I
    .local v32, "bitdepthLuma":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v9

    .line 1402
    .local v9, "displayPrimariesRX":S
    move/from16 v33, v8

    .end local v8    # "colorRange":I
    .local v33, "colorRange":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v8

    .line 1403
    .local v8, "displayPrimariesRY":S
    move-object/from16 v34, v12

    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v34, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v12

    .line 1404
    .local v12, "whitePointX":S
    move/from16 v35, v7

    .end local v7    # "stereoMode":I
    .local v35, "stereoMode":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v7

    .line 1405
    .local v7, "whitePointY":S
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v29

    .line 1406
    .local v29, "maxDisplayMasteringLuminance":J
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedInt()J

    move-result-wide v36

    .line 1408
    .local v36, "minDisplayMasteringLuminance":J
    move-object/from16 v38, v3

    move/from16 v3, v27

    .end local v3    # "mimeType":Ljava/lang/String;
    .local v38, "mimeType":Ljava/lang/String;
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1409
    invoke-virtual {v4, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1410
    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1411
    invoke-virtual {v4, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1412
    invoke-virtual {v4, v14}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1413
    invoke-virtual {v4, v15}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1414
    invoke-virtual {v4, v10}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1415
    invoke-virtual {v4, v12}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1416
    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1417
    const-wide/16 v39, 0x2710

    move/from16 v27, v7

    move/from16 v25, v8

    .end local v7    # "whitePointY":S
    .end local v8    # "displayPrimariesRY":S
    .local v25, "displayPrimariesRY":S
    .local v27, "whitePointY":S
    div-long v7, v29, v39

    long-to-int v3, v7

    int-to-short v3, v3

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1418
    div-long v7, v36, v39

    long-to-int v3, v7

    int-to-short v3, v3

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1419
    .end local v9    # "displayPrimariesRX":S
    .end local v10    # "displayPrimariesBY":S
    .end local v12    # "whitePointX":S
    .end local v13    # "displayPrimariesGX":S
    .end local v14    # "displayPrimariesGY":S
    .end local v15    # "displayPrimariesBX":S
    .end local v25    # "displayPrimariesRY":S
    .end local v27    # "whitePointY":S
    .end local v29    # "maxDisplayMasteringLuminance":J
    .end local v36    # "minDisplayMasteringLuminance":J
    move/from16 v7, p1

    move-object/from16 v25, v4

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    const/4 v4, 0x0

    goto/16 :goto_24

    .end local v4    # "hdrStaticInfo":Ljava/nio/ByteBuffer;
    .end local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v31    # "bitdepthChroma":I
    .end local v32    # "bitdepthLuma":I
    .end local v33    # "colorRange":I
    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v35    # "stereoMode":I
    .end local v38    # "mimeType":Ljava/lang/String;
    .restart local v3    # "mimeType":Ljava/lang/String;
    .local v7, "stereoMode":I
    .local v8, "colorRange":I
    .local v9, "bitdepthLuma":I
    .local v10, "bitdepthChroma":I
    .local v12, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v15, "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .local v25, "hdrStaticInfo":Ljava/nio/ByteBuffer;
    :cond_2a
    move-object/from16 v38, v3

    move/from16 v35, v7

    move/from16 v33, v8

    move/from16 v32, v9

    move/from16 v31, v10

    move-object/from16 v34, v12

    move-object/from16 v24, v15

    move/from16 v3, v27

    .end local v3    # "mimeType":Ljava/lang/String;
    .end local v7    # "stereoMode":I
    .end local v8    # "colorRange":I
    .end local v9    # "bitdepthLuma":I
    .end local v10    # "bitdepthChroma":I
    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v31    # "bitdepthChroma":I
    .restart local v32    # "bitdepthLuma":I
    .restart local v33    # "colorRange":I
    .restart local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v35    # "stereoMode":I
    .restart local v38    # "mimeType":Ljava/lang/String;
    const v4, 0x64323633

    if-ne v2, v4, :cond_2c

    .line 1420
    if-nez v38, :cond_2b

    move v13, v3

    goto :goto_1a

    :cond_2b
    move v13, v14

    :goto_1a
    const/4 v14, 0x0

    invoke-static {v13, v14}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1421
    const-string/jumbo v3, "video/3gpp"

    move/from16 v7, p1

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    const/4 v4, 0x0

    .end local v38    # "mimeType":Ljava/lang/String;
    .restart local v3    # "mimeType":Ljava/lang/String;
    goto/16 :goto_24

    .line 1422
    .end local v3    # "mimeType":Ljava/lang/String;
    .restart local v38    # "mimeType":Ljava/lang/String;
    :cond_2c
    const v4, 0x65736473

    if-ne v2, v4, :cond_2f

    .line 1423
    if-nez v38, :cond_2d

    move v13, v3

    goto :goto_1b

    :cond_2d
    move v13, v14

    :goto_1b
    const/4 v4, 0x0

    invoke-static {v13, v4}, Landroidx/media3/extractor/ExtractorUtil;->checkContainerInput(ZLjava/lang/String;)V

    .line 1424
    invoke-static {v0, v5}, Landroidx/media3/extractor/mp4/BoxParser;->parseEsdsFromParent(Landroidx/media3/common/util/ParsableByteArray;I)Landroidx/media3/extractor/mp4/BoxParser$EsdsData;

    move-result-object v3

    .line 1425
    .end local v19    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .local v3, "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    invoke-static {v3}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$900(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)Ljava/lang/String;

    move-result-object v7

    .line 1426
    .end local v38    # "mimeType":Ljava/lang/String;
    .local v7, "mimeType":Ljava/lang/String;
    invoke-static {v3}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1000(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)[B

    move-result-object v8

    .line 1427
    .local v8, "initializationDataBytes":[B
    if-eqz v8, :cond_2e

    .line 1428
    invoke-static {v8}, Lcom/google/common/collect/ImmutableList;->of(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList;

    move-result-object v12

    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    goto :goto_1c

    .line 1427
    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :cond_2e
    move-object/from16 v12, v34

    .line 1430
    .end local v8    # "initializationDataBytes":[B
    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    :goto_1c
    move-object/from16 v19, v3

    move-object v3, v7

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move/from16 v7, p1

    goto/16 :goto_24

    .end local v3    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .end local v7    # "mimeType":Ljava/lang/String;
    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v19    # "esdsData":Landroidx/media3/extractor/mp4/BoxParser$EsdsData;
    .restart local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v38    # "mimeType":Ljava/lang/String;
    :cond_2f
    const/4 v4, 0x0

    const v7, 0x70617370

    if-ne v2, v7, :cond_30

    .line 1431
    invoke-static {v0, v5}, Landroidx/media3/extractor/mp4/BoxParser;->parsePaspFromParent(Landroidx/media3/common/util/ParsableByteArray;I)F

    move-result v3

    .line 1432
    .end local v21    # "pixelWidthHeightRatio":F
    .local v3, "pixelWidthHeightRatio":F
    const/4 v7, 0x1

    move/from16 v21, v3

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    .end local p1    # "pixelWidthHeightRatioFromPasp":Z
    .local v7, "pixelWidthHeightRatioFromPasp":Z
    goto/16 :goto_24

    .line 1433
    .end local v3    # "pixelWidthHeightRatio":F
    .end local v7    # "pixelWidthHeightRatioFromPasp":Z
    .restart local v21    # "pixelWidthHeightRatio":F
    .restart local p1    # "pixelWidthHeightRatioFromPasp":Z
    :cond_30
    const v7, 0x73763364

    if-ne v2, v7, :cond_31

    .line 1434
    invoke-static {v0, v5, v11}, Landroidx/media3/extractor/mp4/BoxParser;->parseProjFromParent(Landroidx/media3/common/util/ParsableByteArray;II)[B

    move-result-object v3

    move/from16 v7, p1

    move-object/from16 v20, v3

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    .end local v20    # "projectionData":[B
    .local v3, "projectionData":[B
    goto/16 :goto_24

    .line 1435
    .end local v3    # "projectionData":[B
    .restart local v20    # "projectionData":[B
    :cond_31
    const v7, 0x73743364

    if-ne v2, v7, :cond_33

    .line 1436
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v3

    .line 1437
    .local v3, "version":I
    const/4 v7, 0x3

    invoke-virtual {v0, v7}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1438
    if-nez v3, :cond_32

    .line 1439
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v7

    .line 1440
    .local v7, "layout":I
    packed-switch v7, :pswitch_data_0

    goto :goto_1d

    .line 1451
    :pswitch_0
    const/4 v8, 0x3

    .line 1452
    .end local v35    # "stereoMode":I
    .local v8, "stereoMode":I
    move v7, v8

    goto :goto_1e

    .line 1448
    .end local v8    # "stereoMode":I
    .restart local v35    # "stereoMode":I
    :pswitch_1
    const/4 v8, 0x2

    .line 1449
    .end local v35    # "stereoMode":I
    .restart local v8    # "stereoMode":I
    move v7, v8

    goto :goto_1e

    .line 1445
    .end local v8    # "stereoMode":I
    .restart local v35    # "stereoMode":I
    :pswitch_2
    const/4 v8, 0x1

    .line 1446
    .end local v35    # "stereoMode":I
    .restart local v8    # "stereoMode":I
    move v7, v8

    goto :goto_1e

    .line 1442
    .end local v8    # "stereoMode":I
    .restart local v35    # "stereoMode":I
    :pswitch_3
    const/4 v8, 0x0

    .line 1443
    .end local v35    # "stereoMode":I
    .restart local v8    # "stereoMode":I
    move v7, v8

    goto :goto_1e

    .line 1457
    .end local v3    # "version":I
    .end local v7    # "layout":I
    .end local v8    # "stereoMode":I
    .restart local v35    # "stereoMode":I
    :cond_32
    :goto_1d
    move/from16 v7, v35

    .end local v35    # "stereoMode":I
    .local v7, "stereoMode":I
    :goto_1e
    move/from16 v35, v7

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    move/from16 v7, p1

    goto/16 :goto_24

    .end local v7    # "stereoMode":I
    .restart local v35    # "stereoMode":I
    :cond_33
    const v7, 0x636f6c72

    if-ne v2, v7, :cond_38

    .line 1464
    const/4 v12, -0x1

    if-ne v1, v12, :cond_38

    if-ne v6, v12, :cond_38

    .line 1465
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readInt()I

    move-result v7

    .line 1466
    .local v7, "colorType":I
    const v8, 0x6e636c78

    if-eq v7, v8, :cond_35

    const v8, 0x6e636c63

    if-ne v7, v8, :cond_34

    goto :goto_1f

    .line 1484
    :cond_34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unsupported color type: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v7}, Landroidx/media3/container/Mp4Box;->getBoxTypeString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "BoxParsers"

    invoke-static {v8, v3}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_21

    .line 1469
    :cond_35
    :goto_1f
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v8

    .line 1470
    .local v8, "colorPrimaries":I
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedShort()I

    move-result v9

    .line 1471
    .local v9, "transferCharacteristics":I
    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 1477
    const/16 v12, 0x13

    if-ne v11, v12, :cond_36

    .line 1478
    invoke-virtual {v0}, Landroidx/media3/common/util/ParsableByteArray;->readUnsignedByte()I

    move-result v12

    and-int/lit16 v12, v12, 0x80

    if-eqz v12, :cond_36

    move v13, v3

    goto :goto_20

    :cond_36
    move v13, v14

    .line 1479
    .local v13, "fullRangeFlag":Z
    :goto_20
    invoke-static {v8}, Landroidx/media3/common/ColorInfo;->isoColorPrimariesToColorSpace(I)I

    move-result v1

    .line 1480
    if-eqz v13, :cond_37

    move v10, v3

    .line 1481
    .end local v33    # "colorRange":I
    .local v10, "colorRange":I
    :cond_37
    nop

    .line 1482
    invoke-static {v9}, Landroidx/media3/common/ColorInfo;->isoTransferCharacteristicsToColorTransfer(I)I

    move-result v3

    .line 1483
    .end local v6    # "colorTransfer":I
    .end local v8    # "colorPrimaries":I
    .end local v9    # "transferCharacteristics":I
    .end local v13    # "fullRangeFlag":Z
    .local v3, "colorTransfer":I
    move/from16 v7, p1

    move v6, v3

    move v8, v10

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    goto :goto_24

    .line 1488
    .end local v3    # "colorTransfer":I
    .end local v7    # "colorType":I
    .end local v10    # "colorRange":I
    .restart local v6    # "colorTransfer":I
    .restart local v33    # "colorRange":I
    :cond_38
    :goto_21
    move/from16 v7, p1

    move-object/from16 v15, v24

    move-object/from16 v13, v26

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    move-object/from16 v3, v38

    goto :goto_24

    .line 1336
    .end local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v31    # "bitdepthChroma":I
    .end local v32    # "bitdepthLuma":I
    .end local v33    # "colorRange":I
    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v35    # "stereoMode":I
    .end local v38    # "mimeType":Ljava/lang/String;
    .local v3, "mimeType":Ljava/lang/String;
    .local v7, "stereoMode":I
    .local v8, "colorRange":I
    .local v9, "bitdepthLuma":I
    .local v10, "bitdepthChroma":I
    .restart local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :cond_39
    move-object/from16 v38, v3

    move/from16 v35, v7

    move/from16 v33, v8

    move/from16 v32, v9

    move/from16 v31, v10

    move-object/from16 v34, v12

    move-object/from16 v24, v15

    const/4 v4, 0x0

    .line 1337
    .end local v3    # "mimeType":Ljava/lang/String;
    .end local v7    # "stereoMode":I
    .end local v8    # "colorRange":I
    .end local v9    # "bitdepthLuma":I
    .end local v10    # "bitdepthChroma":I
    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v31    # "bitdepthChroma":I
    .restart local v32    # "bitdepthLuma":I
    .restart local v33    # "colorRange":I
    .restart local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v35    # "stereoMode":I
    .restart local v38    # "mimeType":Ljava/lang/String;
    :goto_22
    invoke-static {v0}, Landroidx/media3/extractor/DolbyVisionConfig;->parse(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/extractor/DolbyVisionConfig;

    move-result-object v3

    .line 1338
    .local v3, "dolbyVisionConfig":Landroidx/media3/extractor/DolbyVisionConfig;
    if-eqz v3, :cond_3a

    .line 1339
    iget-object v13, v3, Landroidx/media3/extractor/DolbyVisionConfig;->codecs:Ljava/lang/String;

    .line 1340
    .end local v26    # "codecs":Ljava/lang/String;
    .local v13, "codecs":Ljava/lang/String;
    const-string/jumbo v7, "video/dolby-vision"

    move-object v3, v7

    .end local v38    # "mimeType":Ljava/lang/String;
    .local v7, "mimeType":Ljava/lang/String;
    goto :goto_23

    .line 1338
    .end local v7    # "mimeType":Ljava/lang/String;
    .end local v13    # "codecs":Ljava/lang/String;
    .restart local v26    # "codecs":Ljava/lang/String;
    .restart local v38    # "mimeType":Ljava/lang/String;
    :cond_3a
    move-object/from16 v13, v26

    move-object/from16 v3, v38

    .line 1342
    .end local v26    # "codecs":Ljava/lang/String;
    .end local v38    # "mimeType":Ljava/lang/String;
    .local v3, "mimeType":Ljava/lang/String;
    .restart local v13    # "codecs":Ljava/lang/String;
    :goto_23
    move/from16 v7, p1

    move-object/from16 v15, v24

    move/from16 v10, v31

    move/from16 v9, v32

    move/from16 v8, v33

    move-object/from16 v12, v34

    .line 1488
    .end local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .end local v31    # "bitdepthChroma":I
    .end local v32    # "bitdepthLuma":I
    .end local v33    # "colorRange":I
    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local p1    # "pixelWidthHeightRatioFromPasp":Z
    .local v7, "pixelWidthHeightRatioFromPasp":Z
    .restart local v8    # "colorRange":I
    .restart local v9    # "bitdepthLuma":I
    .restart local v10    # "bitdepthChroma":I
    .restart local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    :goto_24
    add-int v11, p6, v11

    .line 1489
    .end local v2    # "childAtomType":I
    .end local v5    # "childStartPosition":I
    .end local p6    # "childPosition":I
    .local v11, "childPosition":I
    move/from16 v2, p3

    move-object/from16 v4, p7

    move/from16 p1, v7

    move/from16 v5, v23

    move/from16 v14, v28

    move/from16 v7, v35

    goto/16 :goto_4

    .line 1219
    .end local v28    # "atomType":I
    .end local v35    # "stereoMode":I
    .local v7, "stereoMode":I
    .local v14, "atomType":I
    .restart local p1    # "pixelWidthHeightRatioFromPasp":Z
    :cond_3b
    move-object/from16 v38, v3

    move/from16 v35, v7

    move/from16 v33, v8

    move/from16 v32, v9

    move/from16 v31, v10

    move/from16 p6, v11

    move-object/from16 v34, v12

    move-object/from16 v26, v13

    move/from16 v28, v14

    move-object/from16 v24, v15

    const/4 v4, 0x0

    .line 1492
    .end local v3    # "mimeType":Ljava/lang/String;
    .end local v7    # "stereoMode":I
    .end local v8    # "colorRange":I
    .end local v9    # "bitdepthLuma":I
    .end local v10    # "bitdepthChroma":I
    .end local v11    # "childPosition":I
    .end local v12    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .end local v13    # "codecs":Ljava/lang/String;
    .end local v14    # "atomType":I
    .end local v15    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v24    # "vpsData":Landroidx/media3/container/NalUnitUtil$H265VpsData;
    .restart local v26    # "codecs":Ljava/lang/String;
    .restart local v28    # "atomType":I
    .restart local v31    # "bitdepthChroma":I
    .restart local v32    # "bitdepthLuma":I
    .restart local v33    # "colorRange":I
    .restart local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .restart local v35    # "stereoMode":I
    .restart local v38    # "mimeType":Ljava/lang/String;
    .restart local p6    # "childPosition":I
    :goto_25
    if-nez v38, :cond_3c

    .line 1493
    return-void

    .line 1496
    :cond_3c
    new-instance v2, Landroidx/media3/common/Format$Builder;

    invoke-direct {v2}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 1498
    move/from16 v3, p4

    invoke-virtual {v2, v3}, Landroidx/media3/common/Format$Builder;->setId(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1499
    move-object/from16 v5, v38

    .end local v38    # "mimeType":Ljava/lang/String;
    .local v5, "mimeType":Ljava/lang/String;
    invoke-virtual {v2, v5}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1500
    move-object/from16 v13, v26

    .end local v26    # "codecs":Ljava/lang/String;
    .restart local v13    # "codecs":Ljava/lang/String;
    invoke-virtual {v2, v13}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1501
    move/from16 v7, v23

    .end local v23    # "width":I
    .local v7, "width":I
    invoke-virtual {v2, v7}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1502
    move/from16 v8, v22

    .end local v22    # "height":I
    .local v8, "height":I
    invoke-virtual {v2, v8}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1503
    move/from16 v9, v21

    .end local v21    # "pixelWidthHeightRatio":F
    .local v9, "pixelWidthHeightRatio":F
    invoke-virtual {v2, v9}, Landroidx/media3/common/Format$Builder;->setPixelWidthHeightRatio(F)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1504
    move/from16 v10, p5

    invoke-virtual {v2, v10}, Landroidx/media3/common/Format$Builder;->setRotationDegrees(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1505
    move-object/from16 v11, v20

    .end local v20    # "projectionData":[B
    .local v11, "projectionData":[B
    invoke-virtual {v2, v11}, Landroidx/media3/common/Format$Builder;->setProjectionData([B)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1506
    move/from16 v12, v35

    .end local v35    # "stereoMode":I
    .local v12, "stereoMode":I
    invoke-virtual {v2, v12}, Landroidx/media3/common/Format$Builder;->setStereoMode(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1507
    move-object/from16 v14, v34

    .end local v34    # "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    .local v14, "initializationData":Ljava/util/List;, "Ljava/util/List<[B>;"
    invoke-virtual {v2, v14}, Landroidx/media3/common/Format$Builder;->setInitializationData(Ljava/util/List;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1508
    move/from16 v15, v18

    .end local v18    # "maxNumReorderSamples":I
    .local v15, "maxNumReorderSamples":I
    invoke-virtual {v2, v15}, Landroidx/media3/common/Format$Builder;->setMaxNumReorderSamples(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1509
    move-object/from16 v4, v17

    .end local v17    # "drmInitData":Landroidx/media3/common/DrmInitData;
    .local v4, "drmInitData":Landroidx/media3/common/DrmInitData;
    invoke-virtual {v2, v4}, Landroidx/media3/common/Format$Builder;->setDrmInitData(Landroidx/media3/common/DrmInitData;)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    new-instance v0, Landroidx/media3/common/ColorInfo$Builder;

    invoke-direct {v0}, Landroidx/media3/common/ColorInfo$Builder;-><init>()V

    .line 1514
    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo$Builder;->setColorSpace(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1515
    move/from16 v17, v1

    move/from16 v1, v33

    .end local v33    # "colorRange":I
    .local v1, "colorRange":I
    .local v17, "colorSpace":I
    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo$Builder;->setColorRange(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1516
    invoke-virtual {v0, v6}, Landroidx/media3/common/ColorInfo$Builder;->setColorTransfer(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1517
    if-eqz v25, :cond_3d

    invoke-virtual/range {v25 .. v25}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v16

    move/from16 v33, v1

    move-object/from16 v1, v16

    goto :goto_26

    :cond_3d
    move/from16 v33, v1

    const/4 v1, 0x0

    .end local v1    # "colorRange":I
    .restart local v33    # "colorRange":I
    :goto_26
    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo$Builder;->setHdrStaticInfo([B)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1518
    move/from16 v1, v32

    .end local v32    # "bitdepthLuma":I
    .local v1, "bitdepthLuma":I
    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo$Builder;->setLumaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1519
    move/from16 v1, v31

    .end local v31    # "bitdepthChroma":I
    .local v1, "bitdepthChroma":I
    .restart local v32    # "bitdepthLuma":I
    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo$Builder;->setChromaBitdepth(I)Landroidx/media3/common/ColorInfo$Builder;

    move-result-object v0

    .line 1520
    invoke-virtual {v0}, Landroidx/media3/common/ColorInfo$Builder;->build()Landroidx/media3/common/ColorInfo;

    move-result-object v0

    .line 1512
    invoke-virtual {v2, v0}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 1522
    .local v0, "formatBuilder":Landroidx/media3/common/Format$Builder;
    if-eqz v19, :cond_3e

    .line 1523
    nop

    .line 1524
    invoke-static/range {v19 .. v19}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1200(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/media3/common/Format$Builder;->setAverageBitrate(I)Landroidx/media3/common/Format$Builder;

    move-result-object v2

    .line 1525
    invoke-static/range {v19 .. v19}, Landroidx/media3/extractor/mp4/BoxParser$EsdsData;->access$1100(Landroidx/media3/extractor/mp4/BoxParser$EsdsData;)J

    move-result-wide v20

    move-object/from16 v16, v0

    .end local v0    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    .local v16, "formatBuilder":Landroidx/media3/common/Format$Builder;
    invoke-static/range {v20 .. v21}, Lcom/google/common/primitives/Ints;->saturatedCast(J)I

    move-result v0

    invoke-virtual {v2, v0}, Landroidx/media3/common/Format$Builder;->setPeakBitrate(I)Landroidx/media3/common/Format$Builder;

    goto :goto_27

    .line 1522
    .end local v16    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    .restart local v0    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    :cond_3e
    move-object/from16 v16, v0

    .line 1528
    .end local v0    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    .restart local v16    # "formatBuilder":Landroidx/media3/common/Format$Builder;
    :goto_27
    invoke-virtual/range {v16 .. v16}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v0

    move-object/from16 v2, p7

    iput-object v0, v2, Landroidx/media3/extractor/mp4/BoxParser$StsdData;->format:Landroidx/media3/common/Format;

    .line 1529
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseXyz(Landroidx/media3/common/util/ParsableByteArray;)Landroidx/media3/common/Metadata;
    .locals 11
    .param p0, "xyzBox"    # Landroidx/media3/common/util/ParsableByteArray;

    .line 845
    invoke-virtual {p0}, Landroidx/media3/common/util/ParsableByteArray;->readShort()S

    move-result v0

    .line 846
    .local v0, "length":I
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroidx/media3/common/util/ParsableByteArray;->skipBytes(I)V

    .line 847
    invoke-virtual {p0, v0}, Landroidx/media3/common/util/ParsableByteArray;->readString(I)Ljava/lang/String;

    move-result-object v1

    .line 849
    .local v1, "location":Ljava/lang/String;
    const/16 v2, 0x2b

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 850
    .local v2, "plusSignIndex":I
    const/16 v3, 0x2d

    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    .line 851
    .local v3, "minusSignIndex":I
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 853
    .local v4, "latitudeEndIndex":I
    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    .line 854
    .local v6, "latitude":F
    nop

    .line 855
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-virtual {v1, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    .line 856
    .local v7, "longitude":F
    new-instance v9, Landroidx/media3/common/Metadata;

    new-array v8, v8, [Landroidx/media3/common/Metadata$Entry;

    new-instance v10, Landroidx/media3/container/Mp4LocationData;

    invoke-direct {v10, v6, v7}, Landroidx/media3/container/Mp4LocationData;-><init>(FF)V

    aput-object v10, v8, v5

    invoke-direct {v9, v8}, Landroidx/media3/common/Metadata;-><init>([Landroidx/media3/common/Metadata$Entry;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v9

    .line 857
    .end local v6    # "latitude":F
    .end local v7    # "longitude":F
    :catch_0
    move-exception v5

    goto :goto_0

    :catch_1
    move-exception v5

    .line 859
    .local v5, "exception":Ljava/lang/RuntimeException;
    :goto_0
    const/4 v6, 0x0

    return-object v6
.end method
