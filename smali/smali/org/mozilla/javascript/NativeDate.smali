.class final Lorg/mozilla/javascript/NativeDate;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeDate.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ConstructorId_UTC:I = -0x1

.field private static final ConstructorId_now:I = -0x3

.field private static final ConstructorId_parse:I = -0x2

.field private static final DATE_TAG:Ljava/lang/Object;

.field private static final HalfTimeDomain:D = 8.64E15

.field private static final HoursPerDay:D = 24.0

.field private static final Id_constructor:I = 0x1

.field private static final Id_getDate:I = 0x11

.field private static final Id_getDay:I = 0x13

.field private static final Id_getFullYear:I = 0xd

.field private static final Id_getHours:I = 0x15

.field private static final Id_getMilliseconds:I = 0x1b

.field private static final Id_getMinutes:I = 0x17

.field private static final Id_getMonth:I = 0xf

.field private static final Id_getSeconds:I = 0x19

.field private static final Id_getTime:I = 0xb

.field private static final Id_getTimezoneOffset:I = 0x1d

.field private static final Id_getUTCDate:I = 0x12

.field private static final Id_getUTCDay:I = 0x14

.field private static final Id_getUTCFullYear:I = 0xe

.field private static final Id_getUTCHours:I = 0x16

.field private static final Id_getUTCMilliseconds:I = 0x1c

.field private static final Id_getUTCMinutes:I = 0x18

.field private static final Id_getUTCMonth:I = 0x10

.field private static final Id_getUTCSeconds:I = 0x1a

.field private static final Id_getYear:I = 0xc

.field private static final Id_setDate:I = 0x27

.field private static final Id_setFullYear:I = 0x2b

.field private static final Id_setHours:I = 0x25

.field private static final Id_setMilliseconds:I = 0x1f

.field private static final Id_setMinutes:I = 0x23

.field private static final Id_setMonth:I = 0x29

.field private static final Id_setSeconds:I = 0x21

.field private static final Id_setTime:I = 0x1e

.field private static final Id_setUTCDate:I = 0x28

.field private static final Id_setUTCFullYear:I = 0x2c

.field private static final Id_setUTCHours:I = 0x26

.field private static final Id_setUTCMilliseconds:I = 0x20

.field private static final Id_setUTCMinutes:I = 0x24

.field private static final Id_setUTCMonth:I = 0x2a

.field private static final Id_setUTCSeconds:I = 0x22

.field private static final Id_setYear:I = 0x2d

.field private static final Id_toDateString:I = 0x4

.field private static final Id_toGMTString:I = 0x8

.field private static final Id_toISOString:I = 0x2e

.field private static final Id_toJSON:I = 0x2f

.field private static final Id_toLocaleDateString:I = 0x7

.field private static final Id_toLocaleString:I = 0x5

.field private static final Id_toLocaleTimeString:I = 0x6

.field private static final Id_toSource:I = 0x9

.field private static final Id_toString:I = 0x2

.field private static final Id_toTimeString:I = 0x3

.field private static final Id_toUTCString:I = 0x8

.field private static final Id_valueOf:I = 0xa

.field private static final MAXARGS:I = 0x7

.field private static final MAX_PROTOTYPE_ID:I = 0x30

.field private static final MinutesPerDay:D = 1440.0

.field private static final MinutesPerHour:D = 60.0

.field private static final SecondsPerDay:D = 86400.0

.field private static final SecondsPerHour:D = 3600.0

.field private static final SecondsPerMinute:D = 60.0

.field private static final SymbolId_toPrimitive:I = 0x30

.field private static final js_NaN_date_str:Ljava/lang/String; = "Invalid Date"

.field private static final localeDateFormatter:Ljava/time/format/DateTimeFormatter;

.field private static final localeDateFormatterES6:Ljava/time/format/DateTimeFormatter;

.field private static final localeDateTimeFormatter:Ljava/time/format/DateTimeFormatter;

.field private static final localeDateTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

.field private static final localeTimeFormatter:Ljava/time/format/DateTimeFormatter;

.field private static final localeTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

.field private static final msPerDay:D = 8.64E7

.field private static final msPerHour:D = 3600000.0

.field private static final msPerMinute:D = 60000.0

.field private static final msPerSecond:D = 1000.0

.field private static final serialVersionUID:J = -0x7349f3ade5310b76L

.field private static final timeZoneFormatter:Ljava/time/format/DateTimeFormatter;


# instance fields
.field private date:D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    nop

    .line 30
    const-string v0, "Date"

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    .line 1986
    const-string/jumbo v0, "zzz"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->timeZoneFormatter:Ljava/time/format/DateTimeFormatter;

    .line 1988
    nop

    .line 1989
    const-string v0, "MMMM d, yyyy h:mm:ss a z"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatter:Ljava/time/format/DateTimeFormatter;

    .line 1990
    nop

    .line 1991
    const-string v0, "MMMM d, yyyy"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatter:Ljava/time/format/DateTimeFormatter;

    .line 1992
    nop

    .line 1993
    const-string v0, "h:mm:ss a z"

    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatter:Ljava/time/format/DateTimeFormatter;

    .line 1997
    sget-object v0, Ljava/time/format/FormatStyle;->SHORT:Ljava/time/format/FormatStyle;

    .line 1998
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofLocalizedDateTime(Ljava/time/format/FormatStyle;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

    .line 1999
    sget-object v0, Ljava/time/format/FormatStyle;->SHORT:Ljava/time/format/FormatStyle;

    .line 2000
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofLocalizedDate(Ljava/time/format/FormatStyle;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatterES6:Ljava/time/format/DateTimeFormatter;

    .line 2001
    sget-object v0, Ljava/time/format/FormatStyle;->SHORT:Ljava/time/format/FormatStyle;

    .line 2002
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofLocalizedTime(Ljava/time/format/FormatStyle;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

    .line 2001
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    return-void
.end method

.method private static DateFromTime(D)I
    .locals 5
    .param p0, "t"    # D

    .line 679
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v0

    .line 680
    .local v0, "year":I
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v1

    int-to-double v3, v0

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v3

    sub-double/2addr v1, v3

    double-to-int v1, v1

    .line 682
    .local v1, "d":I
    add-int/lit8 v1, v1, -0x3b

    .line 683
    if-gez v1, :cond_1

    .line 684
    const/16 v2, -0x1c

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, 0x1f

    add-int/lit8 v2, v2, 0x1c

    goto :goto_0

    :cond_0
    add-int/lit8 v2, v1, 0x1c

    :goto_0
    add-int/lit8 v2, v2, 0x1

    return v2

    .line 687
    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 688
    if-nez v1, :cond_2

    const/16 v2, 0x1d

    return v2

    .line 689
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 694
    :cond_3
    div-int/lit8 v2, v1, 0x1e

    packed-switch v2, :pswitch_data_0

    .line 736
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 734
    :pswitch_0
    add-int/lit16 v2, v1, -0x113

    add-int/lit8 v2, v2, 0x1

    return v2

    .line 730
    :pswitch_1
    const/16 v2, 0x1e

    .line 731
    .local v2, "mdays":I
    const/16 v3, 0x113

    .line 732
    .local v3, "mstart":I
    goto :goto_1

    .line 726
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_2
    const/16 v2, 0x1f

    .line 727
    .restart local v2    # "mdays":I
    const/16 v3, 0xf5

    .line 728
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 722
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_3
    const/16 v2, 0x1e

    .line 723
    .restart local v2    # "mdays":I
    const/16 v3, 0xd6

    .line 724
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 718
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_4
    const/16 v2, 0x1f

    .line 719
    .restart local v2    # "mdays":I
    const/16 v3, 0xb8

    .line 720
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 714
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_5
    const/16 v2, 0x1f

    .line 715
    .restart local v2    # "mdays":I
    const/16 v3, 0x99

    .line 716
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 710
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_6
    const/16 v2, 0x1e

    .line 711
    .restart local v2    # "mdays":I
    const/16 v3, 0x7a

    .line 712
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 706
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_7
    const/16 v2, 0x1f

    .line 707
    .restart local v2    # "mdays":I
    const/16 v3, 0x5c

    .line 708
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 702
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_8
    const/16 v2, 0x1e

    .line 703
    .restart local v2    # "mdays":I
    const/16 v3, 0x3d

    .line 704
    .restart local v3    # "mstart":I
    goto :goto_1

    .line 698
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_9
    const/16 v2, 0x1f

    .line 699
    .restart local v2    # "mdays":I
    const/16 v3, 0x1f

    .line 700
    .restart local v3    # "mstart":I
    nop

    .line 738
    :goto_1
    sub-int/2addr v1, v3

    .line 739
    if-gez v1, :cond_4

    .line 741
    add-int/2addr v1, v2

    .line 743
    :cond_4
    add-int/lit8 v4, v1, 0x1

    return v4

    .line 696
    .end local v2    # "mdays":I
    .end local v3    # "mstart":I
    :pswitch_a
    add-int/lit8 v2, v1, 0x1

    return v2

    :pswitch_data_0
    .packed-switch 0x0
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

.method private static Day(D)D
    .locals 2
    .param p0, "t"    # D

    .line 542
    const-wide v0, 0x4194997000000000L    # 8.64E7

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private static DayFromMonth(II)D
    .locals 3
    .param p0, "m"    # I
    .param p1, "year"    # I

    .line 592
    mul-int/lit8 v0, p0, 0x1e

    .line 594
    .local v0, "day":I
    const/4 v1, 0x7

    const/4 v2, 0x2

    if-lt p0, v1, :cond_0

    .line 595
    div-int/lit8 v1, p0, 0x2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    goto :goto_0

    .line 596
    :cond_0
    if-lt p0, v2, :cond_1

    .line 597
    add-int/lit8 v1, p0, -0x1

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    goto :goto_0

    .line 599
    :cond_1
    add-int/2addr v0, p0

    .line 602
    :goto_0
    if-lt p0, v2, :cond_2

    invoke-static {p1}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 603
    add-int/lit8 v0, v0, 0x1

    .line 606
    :cond_2
    int-to-double v1, v0

    return-wide v1
.end method

.method private static DayFromYear(D)D
    .locals 6
    .param p0, "y"    # D

    .line 560
    const-wide v0, 0x409ec80000000000L    # 1970.0

    sub-double v0, p0, v0

    const-wide v2, 0x4076d00000000000L    # 365.0

    mul-double/2addr v0, v2

    const-wide v2, 0x409ec40000000000L    # 1969.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    div-double/2addr v2, v4

    .line 561
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    const-wide v2, 0x409db40000000000L    # 1901.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    .line 562
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    const-wide v2, 0x4099040000000000L    # 1601.0

    sub-double v2, p0, v2

    const-wide/high16 v4, 0x4079000000000000L    # 400.0

    div-double/2addr v2, v4

    .line 563
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 560
    return-wide v0
.end method

.method private static DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 763
    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    .line 764
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/NativeDate;->EquivalentYear(I)I

    move-result v2

    .line 765
    .local v2, "year":I
    int-to-double v3, v2

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v5

    int-to-double v5, v5

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v7

    int-to-double v7, v7

    invoke-static/range {v3 .. v8}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v3

    .line 766
    .local v3, "day":D
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide p1

    .line 768
    .end local v2    # "year":I
    .end local v3    # "day":D
    :cond_0
    new-instance v2, Ljava/util/Date;

    double-to-long v3, p1

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    .line 769
    .local v2, "date":Ljava/util/Date;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-wide v0, 0x414b774000000000L    # 3600000.0

    return-wide v0

    .line 770
    :cond_1
    return-wide v0
.end method

.method private static DaysInMonth(II)I
    .locals 1
    .param p0, "year"    # I
    .param p1, "month"    # I

    .line 618
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto :goto_0

    :cond_0
    const/16 v0, 0x1c

    :goto_0
    return v0

    .line 619
    :cond_1
    const/16 v0, 0x8

    if-lt p1, v0, :cond_2

    and-int/lit8 v0, p1, 0x1

    rsub-int/lit8 v0, v0, 0x1f

    goto :goto_1

    :cond_2
    and-int/lit8 v0, p1, 0x1

    add-int/lit8 v0, v0, 0x1e

    :goto_1
    return v0
.end method

.method private static DaysInYear(D)D
    .locals 2
    .param p0, "year"    # D

    .line 610
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 613
    :cond_0
    double-to-int v0, p0

    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide v0, 0x4076e00000000000L    # 366.0

    goto :goto_0

    :cond_1
    const-wide v0, 0x4076d00000000000L    # 365.0

    :goto_0
    return-wide v0

    .line 611
    :cond_2
    :goto_1
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0
.end method

.method private static EquivalentYear(I)I
    .locals 2
    .param p0, "year"    # I

    .line 781
    int-to-double v0, p0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x4

    .line 782
    .local v0, "day":I
    rem-int/lit8 v0, v0, 0x7

    .line 783
    if-gez v0, :cond_0

    add-int/lit8 v0, v0, 0x7

    .line 785
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 786
    packed-switch v0, :pswitch_data_0

    .line 800
    goto :goto_0

    :pswitch_0
    const/16 v1, 0x7b4

    return v1

    .line 798
    :pswitch_1
    const/16 v1, 0x7c4

    return v1

    .line 796
    :pswitch_2
    const/16 v1, 0x7b8

    return v1

    .line 794
    :pswitch_3
    const/16 v1, 0x7c8

    return v1

    .line 792
    :pswitch_4
    const/16 v1, 0x7bc

    return v1

    .line 790
    :pswitch_5
    const/16 v1, 0x7cc

    return v1

    .line 788
    :pswitch_6
    const/16 v1, 0x7c0

    return v1

    .line 803
    :cond_1
    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 817
    :pswitch_7
    const/16 v1, 0x7b9

    return v1

    .line 815
    :pswitch_8
    const/16 v1, 0x7b3

    return v1

    .line 813
    :pswitch_9
    const/16 v1, 0x7bd

    return v1

    .line 811
    :pswitch_a
    const/16 v1, 0x7c2

    return v1

    .line 809
    :pswitch_b
    const/16 v1, 0x7c1

    return v1

    .line 807
    :pswitch_c
    const/16 v1, 0x7b5

    return v1

    .line 805
    :pswitch_d
    const/16 v1, 0x7ba

    return v1

    .line 821
    :goto_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method private static HourFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 835
    const-wide v0, 0x414b774000000000L    # 3600000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4038000000000000L    # 24.0

    rem-double/2addr v0, v2

    .line 836
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 837
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static IsLeapYear(I)Z
    .locals 1
    .param p0, "year"    # I

    .line 553
    rem-int/lit8 v0, p0, 0x4

    if-nez v0, :cond_1

    rem-int/lit8 v0, p0, 0x64

    if-nez v0, :cond_0

    rem-int/lit16 v0, p0, 0x190

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static LocalTime(Lorg/mozilla/javascript/Context;D)D
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 825
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-double v0, v0

    add-double/2addr v0, p1

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    add-double/2addr v0, v2

    return-wide v0
.end method

.method private static MakeDate(DD)D
    .locals 2
    .param p0, "day"    # D
    .param p2, "time"    # D

    .line 878
    const-wide v0, 0x4194997000000000L    # 8.64E7

    mul-double/2addr v0, p0

    add-double/2addr v0, p2

    return-wide v0
.end method

.method private static MakeDay(DDD)D
    .locals 8
    .param p0, "year"    # D
    .param p2, "month"    # D
    .param p4, "date"    # D

    .line 866
    const-wide/high16 v0, 0x4028000000000000L    # 12.0

    div-double v2, p2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    add-double/2addr p0, v2

    .line 868
    rem-double/2addr p2, v0

    .line 869
    const-wide/16 v2, 0x0

    cmpg-double v2, p2, v2

    if-gez v2, :cond_0

    add-double/2addr p2, v0

    .line 871
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->TimeFromYear(D)D

    move-result-wide v0

    const-wide v2, 0x4194997000000000L    # 8.64E7

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    .line 872
    .local v0, "yearday":D
    double-to-int v2, p2

    double-to-int v3, p0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->DayFromMonth(II)D

    move-result-wide v2

    .line 874
    .local v2, "monthday":D
    add-double v4, v0, v2

    add-double/2addr v4, p4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    return-wide v4
.end method

.method private static MakeTime(DDDD)D
    .locals 4
    .param p0, "hour"    # D
    .param p2, "min"    # D
    .param p4, "sec"    # D
    .param p6, "ms"    # D

    .line 862
    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    mul-double v2, p0, v0

    add-double/2addr v2, p2

    mul-double/2addr v2, v0

    add-double/2addr v2, p4

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr v2, v0

    add-double/2addr v2, p6

    return-wide v2
.end method

.method private static MinFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 842
    const-wide v0, 0x40ed4c0000000000L    # 60000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    rem-double/2addr v0, v2

    .line 843
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 844
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static MonthFromTime(D)I
    .locals 5
    .param p0, "t"    # D

    .line 623
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v0

    .line 624
    .local v0, "year":I
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v1

    int-to-double v3, v0

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v3

    sub-double/2addr v1, v3

    double-to-int v1, v1

    .line 626
    .local v1, "d":I
    add-int/lit8 v1, v1, -0x3b

    .line 627
    const/4 v2, 0x1

    if-gez v1, :cond_1

    .line 628
    const/16 v3, -0x1c

    if-ge v1, v3, :cond_0

    const/4 v2, 0x0

    :cond_0
    return v2

    .line 631
    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/NativeDate;->IsLeapYear(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 632
    if-nez v1, :cond_2

    return v2

    .line 633
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 637
    :cond_3
    div-int/lit8 v2, v1, 0x1e

    .line 639
    .local v2, "estimate":I
    packed-switch v2, :pswitch_data_0

    .line 672
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 670
    :pswitch_0
    const/16 v3, 0xb

    return v3

    .line 667
    :pswitch_1
    const/16 v3, 0x113

    .line 668
    .local v3, "mstart":I
    goto :goto_0

    .line 664
    .end local v3    # "mstart":I
    :pswitch_2
    const/16 v3, 0xf5

    .line 665
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 661
    .end local v3    # "mstart":I
    :pswitch_3
    const/16 v3, 0xd6

    .line 662
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 658
    .end local v3    # "mstart":I
    :pswitch_4
    const/16 v3, 0xb8

    .line 659
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 655
    .end local v3    # "mstart":I
    :pswitch_5
    const/16 v3, 0x99

    .line 656
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 652
    .end local v3    # "mstart":I
    :pswitch_6
    const/16 v3, 0x7a

    .line 653
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 649
    .end local v3    # "mstart":I
    :pswitch_7
    const/16 v3, 0x5c

    .line 650
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 646
    .end local v3    # "mstart":I
    :pswitch_8
    const/16 v3, 0x3d

    .line 647
    .restart local v3    # "mstart":I
    goto :goto_0

    .line 643
    .end local v3    # "mstart":I
    :pswitch_9
    const/16 v3, 0x1f

    .line 644
    .restart local v3    # "mstart":I
    nop

    .line 675
    :goto_0
    if-lt v1, v3, :cond_4

    add-int/lit8 v4, v2, 0x2

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v2, 0x1

    :goto_1
    return v4

    .line 641
    .end local v3    # "mstart":I
    :pswitch_a
    const/4 v3, 0x2

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method private static SecFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 849
    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    rem-double/2addr v0, v2

    .line 850
    .local v0, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 851
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static TimeClip(D)D
    .locals 4
    .param p0, "d"    # D

    .line 882
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v0, p0, v0

    if-eqz v0, :cond_2

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v0, p0, v0

    if-eqz v0, :cond_2

    .line 885
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x433eb208c2dc0000L    # 8.64E15

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    .line 888
    :cond_0
    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-lez v2, :cond_1

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    return-wide v0

    .line 889
    :cond_1
    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    return-wide v0

    .line 886
    :cond_2
    :goto_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0
.end method

.method private static TimeFromYear(D)D
    .locals 4
    .param p0, "y"    # D

    .line 567
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DayFromYear(D)D

    move-result-wide v0

    const-wide v2, 0x4194997000000000L    # 8.64E7

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method private static TimeWithinDay(D)D
    .locals 6
    .param p0, "t"    # D

    .line 547
    const-wide v0, 0x4194997000000000L    # 8.64E7

    rem-double v2, p0, v0

    .line 548
    .local v2, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    add-double/2addr v2, v0

    .line 549
    :cond_0
    return-wide v2
.end method

.method private static WeekDay(D)I
    .locals 6
    .param p0, "t"    # D

    .line 748
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    add-double/2addr v0, v2

    .line 749
    .local v0, "result":D
    const-wide/high16 v2, 0x401c000000000000L    # 7.0

    rem-double/2addr v0, v2

    .line 750
    const-wide/16 v4, 0x0

    cmpg-double v4, v0, v4

    if-gez v4, :cond_0

    add-double/2addr v0, v2

    .line 751
    :cond_0
    double-to-int v2, v0

    return v2
.end method

.method private static YearFromTime(D)I
    .locals 11
    .param p0, "t"    # D

    .line 571
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 575
    :cond_0
    const-wide v0, 0x421d63c37f000000L    # 3.1556952E10

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const-wide v2, 0x409ec80000000000L    # 1970.0

    add-double/2addr v0, v2

    .line 576
    .local v0, "y":D
    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->TimeFromYear(D)D

    move-result-wide v2

    .line 583
    .local v2, "t2":D
    cmpl-double v4, v2, p0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-lez v4, :cond_1

    .line 584
    sub-double/2addr v0, v5

    goto :goto_0

    .line 586
    :cond_1
    const-wide v7, 0x4194997000000000L    # 8.64E7

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaysInYear(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v9, v2

    cmpg-double v4, v9, p0

    if-gtz v4, :cond_2

    add-double/2addr v0, v5

    .line 588
    :cond_2
    :goto_0
    double-to-int v4, v0

    return v4

    .line 572
    .end local v0    # "y":D
    .end local v2    # "t2":D
    :cond_3
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method private static append0PaddedUint(Ljava/lang/StringBuilder;II)V
    .locals 3
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "i"    # I
    .param p2, "minWidth"    # I

    .line 1536
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1537
    :cond_0
    const/4 v0, 0x1

    .line 1538
    .local v0, "scale":I
    add-int/lit8 p2, p2, -0x1

    .line 1539
    const/16 v1, 0xa

    if-lt p1, v1, :cond_3

    .line 1540
    const v1, 0x3b9aca00

    if-ge p1, v1, :cond_2

    .line 1542
    :goto_0
    mul-int/lit8 v1, v0, 0xa

    .line 1543
    .local v1, "newScale":I
    if-ge p1, v1, :cond_1

    .line 1544
    goto :goto_1

    .line 1546
    :cond_1
    add-int/lit8 p2, p2, -0x1

    .line 1547
    move v0, v1

    .line 1548
    .end local v1    # "newScale":I
    goto :goto_0

    .line 1551
    :cond_2
    add-int/lit8 p2, p2, -0x9

    .line 1552
    const v0, 0x3b9aca00

    .line 1555
    :cond_3
    :goto_1
    const/16 v1, 0x30

    if-lez p2, :cond_4

    .line 1556
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1557
    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    .line 1559
    :cond_4
    :goto_2
    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    .line 1560
    div-int v2, p1, v0

    add-int/2addr v2, v1

    int-to-char v2, v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1561
    rem-int/2addr p1, v0

    .line 1562
    div-int/lit8 v0, v0, 0xa

    goto :goto_2

    .line 1564
    :cond_5
    add-int/lit8 v1, p1, 0x30

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1565
    return-void
.end method

.method private static appendMonthName(Ljava/lang/StringBuilder;I)V
    .locals 4
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "index"    # I

    .line 1571
    const-string v0, "JanFebMarAprMayJunJulAugSepOctNovDec"

    .line 1574
    .local v0, "months":Ljava/lang/String;
    const/4 v1, 0x3

    mul-int/2addr p1, v1

    .line 1575
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 1576
    add-int v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1575
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1578
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private static appendWeekDayName(Ljava/lang/StringBuilder;I)V
    .locals 4
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .param p1, "index"    # I

    .line 1581
    const-string v0, "SunMonTueWedThuFriSat"

    .line 1582
    .local v0, "days":Ljava/lang/String;
    const/4 v1, 0x3

    mul-int/2addr p1, v1

    .line 1583
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 1584
    add-int v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1583
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1586
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method private static date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D
    .param p3, "methodId"    # I

    .line 1324
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1325
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v1

    .line 1331
    .local v1, "local":D
    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x4

    if-eq p3, v3, :cond_1

    .line 1332
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v3

    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeDate;->appendWeekDayName(Ljava/lang/StringBuilder;I)V

    .line 1333
    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1334
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v6

    invoke-static {v0, v6}, Lorg/mozilla/javascript/NativeDate;->appendMonthName(Ljava/lang/StringBuilder;I)V

    .line 1335
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1336
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v6

    invoke-static {v0, v6, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1337
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1338
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v6

    .line 1339
    .local v6, "year":I
    if-gez v6, :cond_0

    .line 1340
    const/16 v7, 0x2d

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1341
    neg-int v6, v6

    .line 1343
    :cond_0
    invoke-static {v0, v6, v5}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1344
    if-eq p3, v5, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1347
    .end local v6    # "year":I
    :cond_1
    if-eq p3, v5, :cond_4

    .line 1348
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1349
    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1350
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v6

    invoke-static {v0, v6, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1351
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1352
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1356
    nop

    .line 1359
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v3

    int-to-double v3, v3

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v6

    add-double/2addr v3, v6

    const-wide v6, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v3, v6

    .line 1358
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1362
    .local v3, "minutes":I
    div-int/lit8 v4, v3, 0x3c

    mul-int/lit8 v4, v4, 0x64

    rem-int/lit8 v6, v3, 0x3c

    add-int/2addr v4, v6

    .line 1363
    .local v4, "offset":I
    if-lez v4, :cond_2

    .line 1364
    const-string v6, " GMT+"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1366
    :cond_2
    const-string v6, " GMT-"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1367
    neg-int v4, v4

    .line 1369
    :goto_0
    invoke-static {v0, v4, v5}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1373
    const-wide/16 v5, 0x0

    cmpg-double v5, p1, v5

    if-gez v5, :cond_3

    .line 1374
    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/NativeDate;->EquivalentYear(I)I

    move-result v5

    .line 1375
    .local v5, "equiv":I
    int-to-double v6, v5

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v8

    int-to-double v8, v8

    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v10

    int-to-double v10, v10

    invoke-static/range {v6 .. v11}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v6

    .line 1376
    .local v6, "day":D
    invoke-static {p1, p2}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide p1

    .line 1378
    .end local v5    # "equiv":I
    .end local v6    # "day":D
    :cond_3
    const-string v5, " ("

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1379
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/TimeZone;->toZoneId()Ljava/time/ZoneId;

    move-result-object v5

    .line 1380
    .local v5, "zoneid":Ljava/time/ZoneId;
    sget-object v6, Lorg/mozilla/javascript/NativeDate;->timeZoneFormatter:Ljava/time/format/DateTimeFormatter;

    double-to-long v7, p1

    invoke-static {v7, v8}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1381
    const/16 v6, 0x29

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1383
    .end local v3    # "minutes":I
    .end local v4    # "offset":I
    .end local v5    # "zoneid":Ljava/time/ZoneId;
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private static date_msecFromArgs([Ljava/lang/Object;)D
    .locals 21
    .param p0, "args"    # [Ljava/lang/Object;

    .line 917
    move-object/from16 v0, p0

    const/4 v1, 0x7

    new-array v2, v1, [D

    .line 921
    .local v2, "array":[D
    const/4 v3, 0x0

    .local v3, "loop":I
    :goto_0
    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    if-ge v3, v1, :cond_4

    .line 922
    array-length v7, v0

    if-ge v3, v7, :cond_2

    .line 923
    aget-object v4, v0, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 924
    .local v4, "d":D
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    .line 927
    :cond_0
    aget-object v6, v0, v3

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    aput-wide v6, v2, v3

    goto :goto_2

    .line 925
    :cond_1
    :goto_1
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    return-wide v6

    .line 929
    .end local v4    # "d":D
    :cond_2
    if-ne v3, v4, :cond_3

    .line 930
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    aput-wide v4, v2, v3

    goto :goto_2

    .line 932
    :cond_3
    aput-wide v5, v2, v3

    .line 921
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 938
    :cond_4
    const/4 v1, 0x0

    aget-wide v7, v2, v1

    cmpl-double v5, v7, v5

    if-ltz v5, :cond_5

    aget-wide v5, v2, v1

    const-wide v7, 0x4058c00000000000L    # 99.0

    cmpg-double v5, v5, v7

    if-gtz v5, :cond_5

    aget-wide v5, v2, v1

    const-wide v7, 0x409db00000000000L    # 1900.0

    add-double/2addr v5, v7

    aput-wide v5, v2, v1

    .line 940
    :cond_5
    aget-wide v7, v2, v1

    const/4 v1, 0x1

    aget-wide v9, v2, v1

    aget-wide v11, v2, v4

    const/4 v1, 0x3

    aget-wide v13, v2, v1

    const/4 v1, 0x4

    aget-wide v15, v2, v1

    const/4 v1, 0x5

    aget-wide v17, v2, v1

    const/4 v1, 0x6

    aget-wide v19, v2, v1

    invoke-static/range {v7 .. v20}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v4

    return-wide v4
.end method

.method private static date_msecFromDate(DDDDDDD)D
    .locals 6
    .param p0, "year"    # D
    .param p2, "mon"    # D
    .param p4, "mday"    # D
    .param p6, "hour"    # D
    .param p8, "min"    # D
    .param p10, "sec"    # D
    .param p12, "msec"    # D

    .line 907
    invoke-static/range {p0 .. p5}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v0

    .line 908
    .local v0, "day":D
    invoke-static/range {p6 .. p13}, Lorg/mozilla/javascript/NativeDate;->MakeTime(DDDD)D

    move-result-wide v2

    .line 909
    .local v2, "time":D
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v4

    .line 910
    .local v4, "result":D
    return-wide v4
.end method

.method private static date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D
    .locals 42
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "s"    # Ljava/lang/String;

    .line 1116
    move-object/from16 v3, p1

    invoke-static/range {p0 .. p1}, Lorg/mozilla/javascript/NativeDate;->parseISOString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v6

    .line 1117
    .local v6, "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1118
    return-wide v6

    .line 1121
    :cond_0
    const/4 v0, -0x1

    .line 1122
    .local v0, "year":I
    const/4 v1, -0x1

    .line 1123
    .local v1, "mon":I
    const/4 v2, -0x1

    .line 1124
    .local v2, "mday":I
    const/4 v4, -0x1

    .line 1125
    .local v4, "hour":I
    const/4 v5, -0x1

    .line 1126
    .local v5, "min":I
    const/4 v8, -0x1

    .line 1127
    .local v8, "sec":I
    const/4 v9, 0x0

    .line 1128
    .local v9, "c":C
    const/4 v10, 0x0

    .line 1129
    .local v10, "si":C
    const/4 v11, 0x0

    .line 1130
    .local v11, "i":I
    const/4 v12, -0x1

    .line 1131
    .local v12, "n":I
    const-wide/high16 v13, -0x4010000000000000L    # -1.0

    .line 1132
    .local v13, "tzoffset":D
    const/4 v15, 0x0

    .line 1133
    .local v15, "prevc":C
    const/16 v16, 0x0

    .line 1134
    .local v16, "limit":I
    const/16 v17, 0x0

    .line 1136
    .local v17, "seenplusminus":Z
    move/from16 v18, v1

    .end local v1    # "mon":I
    .local v18, "mon":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    move/from16 v41, v8

    move v8, v0

    move v0, v9

    move/from16 v9, v18

    move/from16 v18, v17

    move-wide/from16 v16, v13

    move/from16 v13, v41

    move v14, v10

    move v10, v2

    move v2, v11

    move v11, v4

    move v4, v15

    move v15, v12

    move v12, v5

    .line 1137
    .end local v5    # "min":I
    .end local v17    # "seenplusminus":Z
    .local v0, "c":C
    .local v1, "limit":I
    .local v2, "i":I
    .local v4, "prevc":C
    .local v8, "year":I
    .local v9, "mon":I
    .local v10, "mday":I
    .local v11, "hour":I
    .local v12, "min":I
    .local v13, "sec":I
    .local v14, "si":C
    .local v15, "n":I
    .local v16, "tzoffset":D
    .local v18, "seenplusminus":Z
    :goto_0
    const-wide/high16 v19, -0x4010000000000000L    # -1.0

    const-wide/high16 v21, 0x7ff8000000000000L    # Double.NaN

    if-ge v2, v1, :cond_33

    .line 1138
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1139
    add-int/lit8 v2, v2, 0x1

    .line 1140
    const/16 v5, 0x20

    move-wide/from16 v24, v6

    .end local v6    # "d":D
    .local v24, "d":D
    const/16 v6, 0x30

    const/16 v7, 0x2d

    if-le v0, v5, :cond_30

    const/16 v5, 0x2c

    if-eq v0, v5, :cond_30

    if-ne v0, v7, :cond_1

    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    move/from16 v26, v4

    goto/16 :goto_10

    .line 1149
    :cond_1
    const/16 v5, 0x28

    if-ne v0, v5, :cond_5

    .line 1151
    const/4 v6, 0x1

    .line 1152
    .local v6, "depth":I
    :cond_2
    :goto_1
    if-ge v2, v1, :cond_4

    .line 1153
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1154
    add-int/lit8 v2, v2, 0x1

    .line 1155
    if-ne v0, v5, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1156
    :cond_3
    const/16 v7, 0x29

    if-ne v0, v7, :cond_2

    add-int/lit8 v6, v6, -0x1

    if-gtz v6, :cond_2

    move-wide/from16 v6, v24

    goto :goto_0

    .line 1152
    :cond_4
    move-wide/from16 v6, v24

    goto :goto_0

    .line 1160
    .end local v6    # "depth":I
    :cond_5
    const/16 v5, 0x2b

    if-gt v6, v0, :cond_1e

    const/16 v7, 0x39

    if-gt v0, v7, :cond_1e

    .line 1161
    add-int/lit8 v7, v0, -0x30

    .line 1162
    .end local v15    # "n":I
    .local v7, "n":I
    :goto_2
    if-ge v2, v1, :cond_6

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v15

    move v0, v15

    if-gt v6, v15, :cond_6

    const/16 v15, 0x39

    if-gt v0, v15, :cond_6

    .line 1163
    mul-int/lit8 v15, v7, 0xa

    add-int/2addr v15, v0

    add-int/lit8 v7, v15, -0x30

    .line 1164
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1174
    :cond_6
    const-wide/16 v31, 0x0

    const/16 v6, 0x3c

    if-eq v4, v5, :cond_1a

    const/16 v15, 0x2d

    if-ne v4, v15, :cond_7

    goto/16 :goto_6

    .line 1184
    :cond_7
    const/16 v5, 0x46

    if-ge v7, v5, :cond_15

    const/16 v5, 0x2f

    if-ne v4, v5, :cond_8

    if-ltz v9, :cond_8

    if-ltz v10, :cond_8

    if-gez v8, :cond_8

    goto/16 :goto_3

    .line 1189
    :cond_8
    const/16 v5, 0x3a

    if-ne v0, v5, :cond_b

    .line 1190
    if-gez v11, :cond_9

    move v5, v7

    move v11, v5

    move v15, v7

    .end local v11    # "hour":I
    .local v5, "hour":I
    goto/16 :goto_8

    .line 1191
    .end local v5    # "hour":I
    .restart local v11    # "hour":I
    :cond_9
    if-gez v12, :cond_a

    move v5, v7

    move v12, v5

    move v15, v7

    .end local v12    # "min":I
    .local v5, "min":I
    goto/16 :goto_8

    .line 1192
    .end local v5    # "min":I
    .restart local v12    # "min":I
    :cond_a
    return-wide v21

    .line 1193
    :cond_b
    const/16 v5, 0x2f

    if-ne v0, v5, :cond_e

    .line 1194
    if-gez v9, :cond_c

    add-int/lit8 v5, v7, -0x1

    move v9, v5

    move v15, v7

    .end local v9    # "mon":I
    .local v5, "mon":I
    goto/16 :goto_8

    .line 1195
    .end local v5    # "mon":I
    .restart local v9    # "mon":I
    :cond_c
    if-gez v10, :cond_d

    move v5, v7

    move v10, v5

    move v15, v7

    .end local v10    # "mday":I
    .local v5, "mday":I
    goto/16 :goto_8

    .line 1196
    .end local v5    # "mday":I
    .restart local v10    # "mday":I
    :cond_d
    return-wide v21

    .line 1197
    :cond_e
    if-ge v2, v1, :cond_f

    const/16 v5, 0x2c

    if-eq v0, v5, :cond_f

    const/16 v5, 0x20

    if-le v0, v5, :cond_f

    const/16 v15, 0x2d

    if-eq v0, v15, :cond_f

    .line 1198
    return-wide v21

    .line 1199
    :cond_f
    if-eqz v18, :cond_11

    if-ge v7, v6, :cond_11

    .line 1201
    cmpg-double v5, v16, v31

    if-gez v5, :cond_10

    int-to-double v5, v7

    sub-double v16, v16, v5

    move v15, v7

    goto/16 :goto_8

    .line 1202
    :cond_10
    int-to-double v5, v7

    add-double v16, v16, v5

    move v15, v7

    goto/16 :goto_8

    .line 1203
    :cond_11
    if-ltz v11, :cond_12

    if-gez v12, :cond_12

    .line 1204
    move v5, v7

    move v12, v5

    move v15, v7

    .end local v12    # "min":I
    .local v5, "min":I
    goto/16 :goto_8

    .line 1205
    .end local v5    # "min":I
    .restart local v12    # "min":I
    :cond_12
    if-ltz v12, :cond_13

    if-gez v13, :cond_13

    .line 1206
    move v5, v7

    move v13, v5

    move v15, v7

    .end local v13    # "sec":I
    .local v5, "sec":I
    goto :goto_8

    .line 1207
    .end local v5    # "sec":I
    .restart local v13    # "sec":I
    :cond_13
    if-gez v10, :cond_14

    .line 1208
    move v5, v7

    move v10, v5

    move v15, v7

    .end local v10    # "mday":I
    .local v5, "mday":I
    goto :goto_8

    .line 1210
    .end local v5    # "mday":I
    .restart local v10    # "mday":I
    :cond_14
    return-wide v21

    .line 1185
    :cond_15
    :goto_3
    if-ltz v8, :cond_16

    return-wide v21

    .line 1186
    :cond_16
    const/16 v5, 0x20

    if-le v0, v5, :cond_18

    const/16 v5, 0x2c

    if-eq v0, v5, :cond_18

    const/16 v5, 0x2f

    if-eq v0, v5, :cond_18

    if-lt v2, v1, :cond_17

    goto :goto_4

    .line 1188
    :cond_17
    return-wide v21

    .line 1187
    :cond_18
    :goto_4
    const/16 v5, 0x64

    if-ge v7, v5, :cond_19

    add-int/lit16 v5, v7, 0x76c

    goto :goto_5

    :cond_19
    move v5, v7

    :goto_5
    move v8, v5

    move v15, v7

    .end local v8    # "year":I
    .local v5, "year":I
    goto :goto_8

    .line 1176
    .end local v5    # "year":I
    .restart local v8    # "year":I
    :cond_1a
    :goto_6
    const/4 v15, 0x1

    .line 1179
    .end local v18    # "seenplusminus":Z
    .local v15, "seenplusminus":Z
    move/from16 v23, v6

    const/16 v6, 0x18

    if-ge v7, v6, :cond_1b

    mul-int/lit8 v7, v7, 0x3c

    goto :goto_7

    .line 1180
    :cond_1b
    rem-int/lit8 v6, v7, 0x64

    div-int/lit8 v18, v7, 0x64

    mul-int/lit8 v18, v18, 0x3c

    add-int v7, v6, v18

    .line 1181
    :goto_7
    if-ne v4, v5, :cond_1c

    neg-int v7, v7

    .line 1182
    :cond_1c
    cmpl-double v5, v16, v31

    if-eqz v5, :cond_1d

    cmpl-double v5, v16, v19

    if-eqz v5, :cond_1d

    return-wide v21

    .line 1183
    :cond_1d
    int-to-double v5, v7

    move-wide/from16 v16, v5

    move/from16 v18, v15

    move v15, v7

    .line 1212
    .end local v7    # "n":I
    .local v15, "n":I
    .restart local v18    # "seenplusminus":Z
    :goto_8
    const/4 v4, 0x0

    move-wide/from16 v6, v24

    goto/16 :goto_0

    .line 1213
    :cond_1e
    const/16 v6, 0x2f

    if-eq v0, v6, :cond_2f

    const/16 v6, 0x3a

    if-eq v0, v6, :cond_2f

    if-eq v0, v5, :cond_2f

    const/16 v5, 0x2d

    if-ne v0, v5, :cond_1f

    move v6, v1

    move/from16 v26, v4

    goto/16 :goto_f

    .line 1216
    :cond_1f
    move v5, v4

    .end local v4    # "prevc":C
    .local v5, "prevc":C
    add-int/lit8 v4, v2, -0x1

    move v6, v2

    .line 1217
    .end local v2    # "i":I
    .local v4, "st":I
    .local v6, "i":I
    :goto_9
    if-ge v6, v1, :cond_23

    .line 1218
    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1219
    const/16 v2, 0x41

    if-gt v2, v0, :cond_20

    const/16 v2, 0x5a

    if-le v0, v2, :cond_21

    :cond_20
    const/16 v2, 0x61

    if-gt v2, v0, :cond_22

    const/16 v2, 0x7a

    if-le v0, v2, :cond_21

    goto :goto_a

    .line 1220
    :cond_21
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 1222
    :cond_22
    :goto_a
    move v7, v0

    goto :goto_b

    .line 1217
    :cond_23
    move v7, v0

    .line 1222
    .end local v0    # "c":C
    .local v7, "c":C
    :goto_b
    move v0, v5

    .end local v5    # "prevc":C
    .local v0, "prevc":C
    sub-int v5, v6, v4

    .line 1223
    .local v5, "letterCount":I
    const/4 v2, 0x2

    if-ge v5, v2, :cond_24

    return-wide v21

    .line 1229
    :cond_24
    move/from16 v19, v0

    .end local v0    # "prevc":C
    .local v19, "prevc":C
    const-string v0, "am;pm;monday;tuesday;wednesday;thursday;friday;saturday;sunday;january;february;march;april;may;june;july;august;september;october;november;december;gmt;ut;utc;est;edt;cst;cdt;mst;mdt;pst;pdt;"

    .line 1236
    .local v0, "wtb":Ljava/lang/String;
    const/16 v20, 0x0

    .line 1237
    .local v20, "index":I
    const/16 v23, 0x0

    move/from16 v33, v20

    move/from16 v20, v2

    move/from16 v2, v23

    .line 1238
    .end local v20    # "index":I
    .local v2, "wtbOffset":I
    .local v33, "index":I
    :goto_c
    move/from16 v26, v1

    .end local v1    # "limit":I
    .local v26, "limit":I
    const/16 v1, 0x3b

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v23

    .line 1239
    .local v23, "wtbNext":I
    if-gez v23, :cond_25

    return-wide v21

    .line 1240
    :cond_25
    const/4 v1, 0x1

    move/from16 v41, v19

    move/from16 v19, v6

    move/from16 v6, v26

    move/from16 v26, v41

    move/from16 v41, v20

    move/from16 v20, v7

    move/from16 v7, v41

    .end local v7    # "c":C
    .local v6, "limit":I
    .local v19, "i":I
    .local v20, "c":C
    .local v26, "prevc":C
    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    move-object/from16 v27, v0

    .end local v0    # "wtb":Ljava/lang/String;
    .local v27, "wtb":Ljava/lang/String;
    if-eqz v1, :cond_2e

    .line 1244
    .end local v2    # "wtbOffset":I
    .end local v23    # "wtbNext":I
    const/16 v0, 0xc

    move/from16 v1, v33

    .end local v33    # "index":I
    .local v1, "index":I
    if-ge v1, v7, :cond_29

    .line 1249
    if-gt v11, v0, :cond_28

    if-gez v11, :cond_26

    goto :goto_d

    .line 1251
    :cond_26
    if-nez v1, :cond_27

    .line 1253
    if-ne v11, v0, :cond_2d

    const/4 v0, 0x0

    move v11, v0

    .end local v11    # "hour":I
    .local v0, "hour":I
    goto :goto_e

    .line 1256
    .end local v0    # "hour":I
    .restart local v11    # "hour":I
    :cond_27
    if-eq v11, v0, :cond_2d

    add-int/lit8 v11, v11, 0xc

    goto :goto_e

    .line 1250
    :cond_28
    :goto_d
    return-wide v21

    .line 1258
    :cond_29
    add-int/lit8 v1, v1, -0x2

    const/4 v2, 0x7

    if-ge v1, v2, :cond_2a

    goto :goto_e

    .line 1260
    :cond_2a
    add-int/lit8 v1, v1, -0x7

    if-ge v1, v0, :cond_2c

    .line 1262
    if-gez v9, :cond_2b

    .line 1263
    move v0, v1

    move v9, v0

    .end local v9    # "mon":I
    .local v0, "mon":I
    goto :goto_e

    .line 1265
    .end local v0    # "mon":I
    .restart local v9    # "mon":I
    :cond_2b
    return-wide v21

    .line 1268
    :cond_2c
    add-int/lit8 v1, v1, -0xc

    .line 1270
    packed-switch v1, :pswitch_data_0

    .line 1305
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    goto :goto_e

    .line 1302
    :pswitch_0
    const-wide v16, 0x407a400000000000L    # 420.0

    .line 1303
    goto :goto_e

    .line 1299
    :pswitch_1
    const-wide/high16 v16, 0x407e000000000000L    # 480.0

    .line 1300
    goto :goto_e

    .line 1296
    :pswitch_2
    const-wide v16, 0x4076800000000000L    # 360.0

    .line 1297
    goto :goto_e

    .line 1293
    :pswitch_3
    const-wide v16, 0x407a400000000000L    # 420.0

    .line 1294
    goto :goto_e

    .line 1290
    :pswitch_4
    const-wide v16, 0x4072c00000000000L    # 300.0

    .line 1291
    goto :goto_e

    .line 1287
    :pswitch_5
    const-wide v16, 0x4076800000000000L    # 360.0

    .line 1288
    goto :goto_e

    .line 1284
    :pswitch_6
    const-wide/high16 v16, 0x406e000000000000L    # 240.0

    .line 1285
    goto :goto_e

    .line 1281
    :pswitch_7
    const-wide v16, 0x4072c00000000000L    # 300.0

    .line 1282
    goto :goto_e

    .line 1278
    :pswitch_8
    const-wide/16 v16, 0x0

    .line 1279
    goto :goto_e

    .line 1275
    :pswitch_9
    const-wide/16 v16, 0x0

    .line 1276
    goto :goto_e

    .line 1272
    :pswitch_a
    const-wide/16 v16, 0x0

    .line 1273
    nop

    .line 1308
    .end local v1    # "index":I
    .end local v4    # "st":I
    .end local v5    # "letterCount":I
    .end local v27    # "wtb":Ljava/lang/String;
    :cond_2d
    :goto_e
    move v1, v6

    move/from16 v2, v19

    move/from16 v0, v20

    move-wide/from16 v6, v24

    move/from16 v4, v26

    goto/16 :goto_0

    .line 1241
    .restart local v2    # "wtbOffset":I
    .restart local v4    # "st":I
    .restart local v5    # "letterCount":I
    .restart local v23    # "wtbNext":I
    .restart local v27    # "wtb":Ljava/lang/String;
    .restart local v33    # "index":I
    :cond_2e
    move/from16 v1, v33

    .end local v33    # "index":I
    .restart local v1    # "index":I
    add-int/lit8 v2, v23, 0x1

    .line 1242
    nop

    .end local v23    # "wtbNext":I
    add-int/lit8 v33, v1, 0x1

    .line 1243
    .end local v1    # "index":I
    .restart local v33    # "index":I
    move/from16 v0, v20

    move/from16 v20, v7

    move v7, v0

    move v1, v6

    move/from16 v6, v19

    move/from16 v19, v26

    move-object/from16 v0, v27

    goto/16 :goto_c

    .line 1213
    .end local v5    # "letterCount":I
    .end local v6    # "limit":I
    .end local v19    # "i":I
    .end local v20    # "c":C
    .end local v26    # "prevc":C
    .end local v27    # "wtb":Ljava/lang/String;
    .end local v33    # "index":I
    .local v0, "c":C
    .local v1, "limit":I
    .local v2, "i":I
    .local v4, "prevc":C
    :cond_2f
    move v6, v1

    move/from16 v26, v4

    .line 1214
    .end local v1    # "limit":I
    .end local v4    # "prevc":C
    .restart local v6    # "limit":I
    .restart local v26    # "prevc":C
    :goto_f
    move v4, v0

    move v1, v6

    move-wide/from16 v6, v24

    .end local v26    # "prevc":C
    .restart local v4    # "prevc":C
    goto/16 :goto_0

    .line 1140
    .end local v6    # "limit":I
    .restart local v1    # "limit":I
    :cond_30
    move/from16 v26, v6

    move v6, v1

    move/from16 v1, v26

    move/from16 v26, v4

    .line 1141
    .end local v1    # "limit":I
    .end local v4    # "prevc":C
    .restart local v6    # "limit":I
    .restart local v26    # "prevc":C
    :goto_10
    if-ge v2, v6, :cond_32

    .line 1142
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v14

    .line 1143
    const/16 v5, 0x2d

    if-ne v0, v5, :cond_31

    if-gt v1, v14, :cond_31

    const/16 v7, 0x39

    if-gt v14, v7, :cond_31

    .line 1144
    move v4, v0

    move v1, v6

    move-wide/from16 v6, v24

    .end local v26    # "prevc":C
    .restart local v4    # "prevc":C
    goto/16 :goto_0

    .line 1137
    .end local v4    # "prevc":C
    .restart local v26    # "prevc":C
    :cond_31
    move v1, v6

    move-wide/from16 v6, v24

    move/from16 v4, v26

    goto/16 :goto_0

    .line 1141
    :cond_32
    move v1, v6

    move-wide/from16 v6, v24

    move/from16 v4, v26

    goto/16 :goto_0

    .line 1310
    .end local v24    # "d":D
    .end local v26    # "prevc":C
    .restart local v1    # "limit":I
    .restart local v4    # "prevc":C
    .local v6, "d":D
    :cond_33
    move/from16 v26, v4

    move-wide/from16 v24, v6

    move v6, v1

    .end local v1    # "limit":I
    .end local v4    # "prevc":C
    .local v6, "limit":I
    .restart local v24    # "d":D
    .restart local v26    # "prevc":C
    if-ltz v8, :cond_39

    if-ltz v9, :cond_39

    if-gez v10, :cond_34

    move-object/from16 v4, p0

    move v7, v0

    goto :goto_11

    .line 1311
    :cond_34
    if-gez v13, :cond_35

    const/4 v13, 0x0

    .line 1312
    :cond_35
    if-gez v12, :cond_36

    const/4 v12, 0x0

    .line 1313
    :cond_36
    if-gez v11, :cond_37

    const/4 v11, 0x0

    .line 1315
    :cond_37
    int-to-double v4, v8

    move v7, v0

    .end local v0    # "c":C
    .restart local v7    # "c":C
    int-to-double v0, v9

    move-wide/from16 v29, v0

    int-to-double v0, v10

    move-wide/from16 v31, v0

    int-to-double v0, v11

    move-wide/from16 v33, v0

    int-to-double v0, v12

    move-wide/from16 v35, v0

    int-to-double v0, v13

    const-wide/16 v39, 0x0

    move-wide/from16 v37, v0

    move-wide/from16 v27, v4

    invoke-static/range {v27 .. v40}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v0

    .line 1316
    .local v0, "msec":D
    cmpl-double v4, v16, v19

    if-nez v4, :cond_38

    .line 1318
    move-object/from16 v4, p0

    invoke-static {v4, v0, v1}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v19

    return-wide v19

    .line 1320
    :cond_38
    move-object/from16 v4, p0

    const-wide v19, 0x40ed4c0000000000L    # 60000.0

    mul-double v19, v19, v16

    add-double v19, v0, v19

    return-wide v19

    .line 1310
    .end local v7    # "c":C
    .local v0, "c":C
    :cond_39
    move-object/from16 v4, p0

    move v7, v0

    .end local v0    # "c":C
    .restart local v7    # "c":C
    :goto_11
    return-wide v21

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 34
    new-instance v0, Lorg/mozilla/javascript/NativeDate;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeDate;-><init>()V

    .line 36
    .local v0, "obj":Lorg/mozilla/javascript/NativeDate;
    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 37
    const/16 v1, 0x30

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeDate;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 38
    return-void
.end method

.method private static internalUTC(Lorg/mozilla/javascript/Context;D)D
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D

    .line 829
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-double v0, v0

    sub-double v0, p1, v0

    .line 830
    .local v0, "local":D
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    sub-double v2, v0, v2

    return-wide v2
.end method

.method private static jsConstructor(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1388
    new-instance v0, Lorg/mozilla/javascript/NativeDate;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeDate;-><init>()V

    .line 1392
    .local v0, "obj":Lorg/mozilla/javascript/NativeDate;
    array-length v1, p1

    if-nez v1, :cond_0

    .line 1393
    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v1

    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1394
    return-object v0

    .line 1398
    :cond_0
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 1399
    const/4 v1, 0x0

    aget-object v1, p1, v1

    .line 1400
    .local v1, "value":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeDate;

    if-eqz v2, :cond_1

    .line 1401
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeDate;

    iget-wide v2, v2, Lorg/mozilla/javascript/NativeDate;->date:D

    iput-wide v2, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1402
    return-object v0

    .line 1404
    :cond_1
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toPrimitive(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1406
    .local v2, "v":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/CharSequence;

    if-eqz v3, :cond_2

    .line 1408
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lorg/mozilla/javascript/NativeDate;->date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v3

    .local v3, "date":D
    goto :goto_0

    .line 1411
    .end local v3    # "date":D
    :cond_2
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v3

    .line 1413
    .restart local v3    # "date":D
    :goto_0
    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v5

    iput-wide v5, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1414
    return-object v0

    .line 1417
    .end local v1    # "value":Ljava/lang/Object;
    .end local v2    # "v":Ljava/lang/Object;
    .end local v3    # "date":D
    :cond_3
    invoke-static {p1}, Lorg/mozilla/javascript/NativeDate;->date_msecFromArgs([Ljava/lang/Object;)D

    move-result-wide v1

    .line 1419
    .local v1, "time":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {p0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v3

    invoke-static {v3, v4}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v1

    .line 1421
    :cond_4
    iput-wide v1, v0, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 1423
    return-object v0
.end method

.method private static jsStaticFunction_UTC([Ljava/lang/Object;)D
    .locals 2
    .param p0, "args"    # [Ljava/lang/Object;

    .line 945
    array-length v0, p0

    if-nez v0, :cond_0

    .line 946
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    .line 948
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/NativeDate;->date_msecFromArgs([Ljava/lang/Object;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v0

    return-wide v0
.end method

.method private static js_toISOString(D)Ljava/lang/String;
    .locals 5
    .param p0, "t"    # D

    .line 1507
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x1b

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1509
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v1

    .line 1510
    .local v1, "year":I
    const/4 v2, 0x6

    const/16 v3, 0x2d

    if-gez v1, :cond_0

    .line 1511
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1512
    neg-int v4, v1

    invoke-static {v0, v4, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    goto :goto_0

    .line 1513
    :cond_0
    const/16 v4, 0x270f

    if-le v1, v4, :cond_1

    .line 1514
    const/16 v4, 0x2b

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1515
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    goto :goto_0

    .line 1517
    :cond_1
    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1519
    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1520
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1521
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1522
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1523
    const/16 v2, 0x54

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1524
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1525
    const/16 v2, 0x3a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1526
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v3

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1527
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1528
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v2

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1529
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1530
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1531
    const/16 v2, 0x5a

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1532
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static js_toUTCString(D)Ljava/lang/String;
    .locals 5
    .param p0, "date"    # D

    .line 1482
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1484
    .local v0, "result":Ljava/lang/StringBuilder;
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->appendWeekDayName(Ljava/lang/StringBuilder;I)V

    .line 1485
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1486
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1487
    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1488
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v3

    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeDate;->appendMonthName(Ljava/lang/StringBuilder;I)V

    .line 1489
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1490
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v3

    .line 1491
    .local v3, "year":I
    if-gez v3, :cond_0

    .line 1492
    const/16 v4, 0x2d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1493
    neg-int v3, v3

    .line 1495
    :cond_0
    const/4 v4, 0x4

    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1496
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1497
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v1

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1498
    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1499
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v4

    invoke-static {v0, v4, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1500
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1501
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v1

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/NativeDate;->append0PaddedUint(Ljava/lang/StringBuilder;II)V

    .line 1502
    const-string v1, " GMT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1503
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static makeDate(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D
    .locals 21
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "date"    # D
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "methodId"    # I

    .line 1685
    move-object/from16 v0, p3

    array-length v1, v0

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    if-nez v1, :cond_0

    .line 1686
    return-wide v2

    .line 1690
    :cond_0
    const/4 v1, 0x1

    .line 1691
    .local v1, "local":Z
    packed-switch p4, :pswitch_data_0

    .line 1714
    move-object/from16 v2, p0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 1707
    :pswitch_0
    const/4 v1, 0x0

    .line 1710
    :pswitch_1
    const/4 v4, 0x3

    .line 1711
    .local v4, "maxargs":I
    goto :goto_0

    .line 1700
    .end local v4    # "maxargs":I
    :pswitch_2
    const/4 v1, 0x0

    .line 1703
    :pswitch_3
    const/4 v4, 0x2

    .line 1704
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1693
    .end local v4    # "maxargs":I
    :pswitch_4
    const/4 v1, 0x0

    .line 1696
    :pswitch_5
    const/4 v4, 0x1

    .line 1697
    .restart local v4    # "maxargs":I
    nop

    .line 1717
    :goto_0
    const/4 v5, 0x0

    .line 1718
    .local v5, "hasNaN":Z
    array-length v6, v0

    if-ge v6, v4, :cond_1

    array-length v6, v0

    goto :goto_1

    :cond_1
    move v6, v4

    .line 1719
    .local v6, "numNums":I
    :goto_1
    const/4 v7, 0x1

    if-gt v7, v6, :cond_d

    const/4 v8, 0x3

    if-gt v6, v8, :cond_d

    .line 1720
    new-array v9, v8, [D

    .line 1721
    .local v9, "nums":[D
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    if-ge v10, v6, :cond_4

    .line 1722
    aget-object v11, v0, v10

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v11

    .line 1723
    .local v11, "d":D
    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v13

    if-nez v13, :cond_3

    invoke-static {v11, v12}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v13

    if-eqz v13, :cond_2

    goto :goto_3

    .line 1726
    :cond_2
    invoke-static {v11, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(D)D

    move-result-wide v13

    aput-wide v13, v9, v10

    goto :goto_4

    .line 1724
    :cond_3
    :goto_3
    const/4 v5, 0x1

    .line 1721
    .end local v11    # "d":D
    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1731
    .end local v10    # "i":I
    :cond_4
    if-eqz v5, :cond_5

    .line 1732
    return-wide v2

    .line 1735
    :cond_5
    const/4 v10, 0x0

    .restart local v10    # "i":I
    move v11, v6

    .line 1741
    .local v11, "stop":I
    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 1742
    if-ge v4, v8, :cond_6

    .line 1743
    return-wide v2

    .line 1745
    :cond_6
    const-wide/16 v2, 0x0

    .local v2, "lorutime":D
    goto :goto_5

    .line 1747
    .end local v2    # "lorutime":D
    :cond_7
    if-eqz v1, :cond_8

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    .restart local v2    # "lorutime":D
    goto :goto_5

    .line 1748
    .end local v2    # "lorutime":D
    :cond_8
    move-wide/from16 v2, p1

    .line 1751
    .restart local v2    # "lorutime":D
    :goto_5
    if-lt v4, v8, :cond_9

    if-ge v10, v11, :cond_9

    add-int/lit8 v8, v10, 0x1

    .end local v10    # "i":I
    .local v8, "i":I
    aget-wide v12, v9, v10

    move v10, v8

    .local v12, "year":D
    goto :goto_6

    .line 1752
    .end local v8    # "i":I
    .end local v12    # "year":D
    .restart local v10    # "i":I
    :cond_9
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v8

    int-to-double v12, v8

    .line 1754
    .restart local v12    # "year":D
    :goto_6
    const/4 v8, 0x2

    if-lt v4, v8, :cond_a

    if-ge v10, v11, :cond_a

    add-int/lit8 v8, v10, 0x1

    .end local v10    # "i":I
    .restart local v8    # "i":I
    aget-wide v14, v9, v10

    move v10, v8

    .local v14, "month":D
    goto :goto_7

    .line 1755
    .end local v8    # "i":I
    .end local v14    # "month":D
    .restart local v10    # "i":I
    :cond_a
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v8

    int-to-double v14, v8

    .line 1757
    .restart local v14    # "month":D
    :goto_7
    if-lt v4, v7, :cond_b

    if-ge v10, v11, :cond_b

    add-int/lit8 v7, v10, 0x1

    .end local v10    # "i":I
    .local v7, "i":I
    aget-wide v16, v9, v10

    move v10, v7

    .local v16, "day":D
    goto :goto_8

    .line 1758
    .end local v7    # "i":I
    .end local v16    # "day":D
    .restart local v10    # "i":I
    :cond_b
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v7

    int-to-double v7, v7

    move-wide/from16 v16, v7

    .line 1760
    .restart local v16    # "day":D
    :goto_8
    invoke-static/range {v12 .. v17}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v7

    .line 1761
    .end local v16    # "day":D
    .local v7, "day":D
    move/from16 v16, v1

    .end local v1    # "local":Z
    .local v16, "local":Z
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v0

    invoke-static {v7, v8, v0, v1}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v0

    .line 1763
    .local v0, "result":D
    if-eqz v16, :cond_c

    move-wide/from16 v17, v2

    move-object/from16 v2, p0

    .end local v2    # "lorutime":D
    .local v17, "lorutime":D
    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v0

    goto :goto_9

    .end local v17    # "lorutime":D
    .restart local v2    # "lorutime":D
    :cond_c
    move-wide/from16 v17, v2

    move-object/from16 v2, p0

    .line 1765
    .end local v2    # "lorutime":D
    .restart local v17    # "lorutime":D
    :goto_9
    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v19

    return-wide v19

    .line 1719
    .end local v0    # "result":D
    .end local v7    # "day":D
    .end local v9    # "nums":[D
    .end local v10    # "i":I
    .end local v11    # "stop":I
    .end local v12    # "year":D
    .end local v14    # "month":D
    .end local v16    # "local":Z
    .end local v17    # "lorutime":D
    .restart local v1    # "local":Z
    :cond_d
    move-object/from16 v2, p0

    move/from16 v16, v1

    .end local v1    # "local":Z
    .restart local v16    # "local":Z
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x27
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static makeTime(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D
    .locals 25
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "date"    # D
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "methodId"    # I

    .line 1589
    move-object/from16 v0, p3

    array-length v1, v0

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    if-nez v1, :cond_0

    .line 1599
    return-wide v2

    .line 1603
    :cond_0
    const/4 v1, 0x1

    .line 1604
    .local v1, "local":Z
    packed-switch p4, :pswitch_data_0

    .line 1634
    move-object/from16 v0, p0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1627
    :pswitch_0
    const/4 v1, 0x0

    .line 1630
    :pswitch_1
    const/4 v4, 0x4

    .line 1631
    .local v4, "maxargs":I
    goto :goto_0

    .line 1620
    .end local v4    # "maxargs":I
    :pswitch_2
    const/4 v1, 0x0

    .line 1623
    :pswitch_3
    const/4 v4, 0x3

    .line 1624
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1613
    .end local v4    # "maxargs":I
    :pswitch_4
    const/4 v1, 0x0

    .line 1616
    :pswitch_5
    const/4 v4, 0x2

    .line 1617
    .restart local v4    # "maxargs":I
    goto :goto_0

    .line 1606
    .end local v4    # "maxargs":I
    :pswitch_6
    const/4 v1, 0x0

    .line 1609
    :pswitch_7
    const/4 v4, 0x1

    .line 1610
    .restart local v4    # "maxargs":I
    nop

    .line 1637
    :goto_0
    const/4 v5, 0x0

    .line 1638
    .local v5, "hasNaN":Z
    array-length v6, v0

    if-ge v6, v4, :cond_1

    array-length v6, v0

    goto :goto_1

    :cond_1
    move v6, v4

    .line 1639
    .local v6, "numNums":I
    :goto_1
    const/4 v7, 0x4

    if-gt v6, v7, :cond_d

    .line 1640
    new-array v8, v7, [D

    .line 1641
    .local v8, "nums":[D
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    if-ge v9, v6, :cond_4

    .line 1642
    aget-object v10, v0, v9

    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v10

    .line 1643
    .local v10, "d":D
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    move-result v12

    if-nez v12, :cond_3

    invoke-static {v10, v11}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_3

    .line 1646
    :cond_2
    invoke-static {v10, v11}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(D)D

    move-result-wide v12

    aput-wide v12, v8, v9

    goto :goto_4

    .line 1644
    :cond_3
    :goto_3
    const/4 v5, 0x1

    .line 1641
    .end local v10    # "d":D
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 1652
    .end local v9    # "i":I
    :cond_4
    if-nez v5, :cond_c

    invoke-static/range {p1 .. p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-eqz v9, :cond_5

    move-object/from16 v0, p0

    move/from16 v19, v1

    goto/16 :goto_b

    .line 1656
    :cond_5
    const/4 v2, 0x0

    .local v2, "i":I
    move v3, v6

    .line 1660
    .local v3, "stop":I
    if-eqz v1, :cond_6

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v9

    .local v9, "lorutime":D
    goto :goto_5

    .line 1661
    .end local v9    # "lorutime":D
    :cond_6
    move-wide/from16 v9, p1

    .line 1663
    .restart local v9    # "lorutime":D
    :goto_5
    if-lt v4, v7, :cond_7

    if-ge v2, v3, :cond_7

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .local v7, "i":I
    aget-wide v11, v8, v2

    move v2, v7

    .local v11, "hour":D
    goto :goto_6

    .line 1664
    .end local v7    # "i":I
    .end local v11    # "hour":D
    .restart local v2    # "i":I
    :cond_7
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v7

    int-to-double v11, v7

    .line 1666
    .restart local v11    # "hour":D
    :goto_6
    const/4 v7, 0x3

    if-lt v4, v7, :cond_8

    if-ge v2, v3, :cond_8

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .restart local v7    # "i":I
    aget-wide v13, v8, v2

    move v2, v7

    .local v13, "min":D
    goto :goto_7

    .line 1667
    .end local v7    # "i":I
    .end local v13    # "min":D
    .restart local v2    # "i":I
    :cond_8
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v7

    int-to-double v13, v7

    .line 1669
    .restart local v13    # "min":D
    :goto_7
    const/4 v7, 0x2

    if-lt v4, v7, :cond_9

    if-ge v2, v3, :cond_9

    add-int/lit8 v7, v2, 0x1

    .end local v2    # "i":I
    .restart local v7    # "i":I
    aget-wide v15, v8, v2

    move/from16 v19, v1

    move v2, v7

    .local v15, "sec":D
    goto :goto_8

    .line 1670
    .end local v7    # "i":I
    .end local v15    # "sec":D
    .restart local v2    # "i":I
    :cond_9
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v7

    move/from16 v19, v1

    .end local v1    # "local":Z
    .local v19, "local":Z
    int-to-double v0, v7

    move-wide v15, v0

    .line 1672
    .restart local v15    # "sec":D
    :goto_8
    const/4 v0, 0x1

    if-lt v4, v0, :cond_a

    if-ge v2, v3, :cond_a

    add-int/lit8 v0, v2, 0x1

    .end local v2    # "i":I
    .local v0, "i":I
    aget-wide v1, v8, v2

    move-wide/from16 v17, v1

    move v2, v0

    .local v1, "msec":D
    goto :goto_9

    .line 1673
    .end local v0    # "i":I
    .end local v1    # "msec":D
    .restart local v2    # "i":I
    :cond_a
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v0

    int-to-double v0, v0

    move-wide/from16 v17, v0

    .line 1675
    .local v17, "msec":D
    :goto_9
    invoke-static/range {v11 .. v18}, Lorg/mozilla/javascript/NativeDate;->MakeTime(DDDD)D

    move-result-wide v0

    .line 1676
    .local v0, "time":D
    move/from16 v20, v2

    move v7, v3

    .end local v2    # "i":I
    .end local v3    # "stop":I
    .local v7, "stop":I
    .local v20, "i":I
    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->Day(D)D

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v2

    .line 1678
    .local v2, "result":D
    if-eqz v19, :cond_b

    move-wide/from16 v21, v0

    move-object/from16 v0, p0

    .end local v0    # "time":D
    .local v21, "time":D
    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v2

    goto :goto_a

    .end local v21    # "time":D
    .restart local v0    # "time":D
    :cond_b
    move-wide/from16 v21, v0

    move-object/from16 v0, p0

    .line 1680
    .end local v0    # "time":D
    .restart local v21    # "time":D
    :goto_a
    invoke-static {v2, v3}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v23

    return-wide v23

    .line 1652
    .end local v2    # "result":D
    .end local v7    # "stop":I
    .end local v9    # "lorutime":D
    .end local v11    # "hour":D
    .end local v13    # "min":D
    .end local v15    # "sec":D
    .end local v17    # "msec":D
    .end local v19    # "local":Z
    .end local v20    # "i":I
    .end local v21    # "time":D
    .local v1, "local":Z
    :cond_c
    move-object/from16 v0, p0

    move/from16 v19, v1

    .line 1653
    .end local v1    # "local":Z
    .restart local v19    # "local":Z
    :goto_b
    return-wide v2

    .line 1639
    .end local v8    # "nums":[D
    .end local v19    # "local":Z
    .restart local v1    # "local":Z
    :cond_d
    move/from16 v19, v1

    .end local v1    # "local":Z
    .restart local v19    # "local":Z
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x1f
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

.method private static msFromTime(D)I
    .locals 6
    .param p0, "t"    # D

    .line 856
    const-wide v0, 0x408f400000000000L    # 1000.0

    rem-double v2, p0, v0

    .line 857
    .local v2, "result":D
    const-wide/16 v4, 0x0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_0

    add-double/2addr v2, v0

    .line 858
    :cond_0
    double-to-int v0, v2

    return v0
.end method

.method private static now()D
    .locals 2

    .line 755
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    long-to-double v0, v0

    return-wide v0
.end method

.method private static parseISOString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D
    .locals 51
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "s"    # Ljava/lang/String;

    .line 962
    move-object/from16 v0, p1

    const/4 v1, -0x1

    .line 963
    .local v1, "ERROR":I
    const/4 v2, 0x0

    .local v2, "YEAR":I
    const/4 v3, 0x1

    .local v3, "MONTH":I
    const/4 v4, 0x2

    .line 964
    .local v4, "DAY":I
    const/4 v5, 0x3

    .local v5, "HOUR":I
    const/4 v6, 0x4

    .local v6, "MIN":I
    const/4 v7, 0x5

    .local v7, "SEC":I
    const/4 v8, 0x6

    .line 965
    .local v8, "MSEC":I
    const/4 v9, 0x7

    .local v9, "TZHOUR":I
    const/16 v10, 0x8

    .line 966
    .local v10, "TZMIN":I
    const/4 v11, 0x0

    .line 968
    .local v11, "state":I
    const/16 v12, 0x9

    new-array v12, v12, [I

    fill-array-data v12, :array_0

    .line 969
    .local v12, "values":[I
    const/4 v13, 0x0

    .line 970
    .local v13, "timeSpecified":Z
    const/4 v14, 0x4

    .local v14, "yearlen":I
    const/4 v15, 0x1

    .local v15, "yearmod":I
    const/16 v16, 0x1

    .line 971
    .local v16, "tzmod":I
    const/16 v17, 0x0

    move/from16 v18, v1

    .end local v1    # "ERROR":I
    .local v17, "i":I
    .local v18, "ERROR":I
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 972
    .local v1, "len":I
    move/from16 v19, v2

    .end local v2    # "YEAR":I
    .local v19, "YEAR":I
    const/16 v23, 0x1

    if-eqz v1, :cond_3

    .line 973
    move/from16 v26, v3

    const/4 v2, 0x0

    .end local v3    # "MONTH":I
    .local v26, "MONTH":I
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 974
    .local v3, "c":C
    const/16 v2, 0x2b

    if-eq v3, v2, :cond_1

    const/16 v2, 0x2d

    if-ne v3, v2, :cond_0

    goto :goto_0

    .line 979
    :cond_0
    const/16 v2, 0x54

    if-ne v3, v2, :cond_4

    .line 981
    add-int/lit8 v17, v17, 0x1

    .line 982
    const/4 v11, 0x3

    move/from16 v2, v16

    goto :goto_2

    .line 976
    :cond_1
    :goto_0
    add-int/lit8 v17, v17, 0x1

    .line 977
    const/4 v14, 0x6

    .line 978
    const/16 v2, 0x2d

    if-ne v3, v2, :cond_2

    const/4 v2, -0x1

    goto :goto_1

    :cond_2
    move/from16 v2, v23

    :goto_1
    move v15, v2

    move/from16 v2, v16

    goto :goto_2

    .line 972
    .end local v26    # "MONTH":I
    .local v3, "MONTH":I
    :cond_3
    move/from16 v26, v3

    .line 986
    .end local v3    # "MONTH":I
    .restart local v26    # "MONTH":I
    :cond_4
    move/from16 v2, v16

    .end local v16    # "tzmod":I
    .local v2, "tzmod":I
    :goto_2
    const/16 v16, 0x5

    const/16 v27, 0x4

    const/16 v28, 0x2

    const/16 v29, 0x8

    const/16 v30, 0x3

    const/4 v3, -0x1

    const/16 v32, 0x7

    if-eq v11, v3, :cond_1c

    .line 987
    if-nez v11, :cond_5

    move v3, v14

    goto :goto_3

    :cond_5
    const/4 v3, 0x6

    if-ne v11, v3, :cond_6

    move/from16 v3, v30

    goto :goto_3

    :cond_6
    move/from16 v3, v28

    :goto_3
    add-int v3, v17, v3

    .line 988
    .local v3, "m":I
    if-le v3, v1, :cond_7

    .line 989
    const/4 v11, -0x1

    .line 990
    move/from16 v34, v4

    move/from16 v36, v5

    move/from16 v4, v17

    goto/16 :goto_13

    .line 993
    :cond_7
    const/16 v33, 0x0

    move/from16 v34, v4

    move/from16 v4, v17

    .line 994
    .end local v17    # "i":I
    .local v4, "i":I
    .local v33, "value":I
    .local v34, "DAY":I
    :goto_4
    if-ge v4, v3, :cond_a

    .line 995
    move/from16 v35, v3

    .end local v3    # "m":I
    .local v35, "m":I
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 996
    .local v3, "c":C
    move/from16 v36, v5

    .end local v5    # "HOUR":I
    .local v36, "HOUR":I
    const/16 v5, 0x30

    if-lt v3, v5, :cond_9

    const/16 v5, 0x39

    if-le v3, v5, :cond_8

    goto :goto_5

    .line 1000
    :cond_8
    mul-int/lit8 v5, v33, 0xa

    add-int/lit8 v17, v3, -0x30

    add-int v33, v5, v17

    .line 994
    .end local v3    # "c":C
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v35

    move/from16 v5, v36

    goto :goto_4

    .line 997
    .restart local v3    # "c":C
    :cond_9
    :goto_5
    const/4 v11, -0x1

    .line 998
    goto/16 :goto_13

    .line 1002
    .end local v35    # "m":I
    .end local v36    # "HOUR":I
    .local v3, "m":I
    .restart local v5    # "HOUR":I
    :cond_a
    move/from16 v35, v3

    move/from16 v36, v5

    .end local v3    # "m":I
    .end local v5    # "HOUR":I
    .restart local v35    # "m":I
    .restart local v36    # "HOUR":I
    aput v33, v12, v11

    .line 1004
    if-ne v4, v1, :cond_b

    .line 1006
    sparse-switch v11, :sswitch_data_0

    goto :goto_6

    .line 1009
    :sswitch_0
    const/4 v11, -0x1

    .line 1011
    :goto_6
    goto/16 :goto_13

    .line 1014
    :cond_b
    add-int/lit8 v17, v4, 0x1

    .end local v4    # "i":I
    .restart local v17    # "i":I
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1015
    .local v3, "c":C
    const/16 v4, 0x5a

    if-ne v3, v4, :cond_c

    .line 1017
    const/16 v24, 0x0

    aput v24, v12, v32

    .line 1018
    aput v24, v12, v29

    .line 1019
    packed-switch v11, :pswitch_data_0

    .line 1025
    const/4 v11, -0x1

    .line 1027
    move/from16 v4, v17

    goto/16 :goto_13

    .line 1023
    :pswitch_0
    move/from16 v4, v17

    goto/16 :goto_13

    .line 1031
    :cond_c
    const/16 v4, 0x3a

    packed-switch v11, :pswitch_data_1

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1062
    :pswitch_1
    const/4 v4, -0x1

    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    .end local v11    # "state":I
    .local v4, "state":I
    goto/16 :goto_10

    .line 1046
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_2
    if-eq v3, v4, :cond_d

    .line 1048
    add-int/lit8 v17, v17, -0x1

    .line 1050
    :cond_d
    const/16 v4, 0x8

    .line 1051
    .end local v11    # "state":I
    .restart local v4    # "state":I
    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1059
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_3
    const/16 v4, 0x2b

    if-eq v3, v4, :cond_f

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_e

    goto :goto_7

    :cond_e
    const/4 v4, -0x1

    goto :goto_8

    :cond_f
    :goto_7
    move/from16 v4, v32

    .line 1060
    .end local v11    # "state":I
    .restart local v4    # "state":I
    :goto_8
    move v11, v4

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto/16 :goto_10

    .line 1056
    .end local v4    # "state":I
    .restart local v11    # "state":I
    :pswitch_4
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_10

    const/16 v31, 0x6

    goto :goto_a

    :cond_10
    const/16 v4, 0x2b

    if-eq v3, v4, :cond_12

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_11

    goto :goto_9

    :cond_11
    const/16 v31, -0x1

    goto :goto_a

    :cond_12
    :goto_9
    move/from16 v31, v32

    .line 1057
    .end local v11    # "state":I
    .local v31, "state":I
    :goto_a
    move/from16 v11, v31

    const/16 v4, 0x54

    const/16 v5, 0x2b

    goto :goto_10

    .line 1053
    .end local v31    # "state":I
    .restart local v11    # "state":I
    :pswitch_5
    const/16 v5, 0x2b

    if-ne v3, v4, :cond_13

    goto :goto_c

    :cond_13
    if-eq v3, v5, :cond_15

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_14

    goto :goto_b

    :cond_14
    const/16 v16, -0x1

    goto :goto_c

    :cond_15
    :goto_b
    move/from16 v16, v32

    .line 1054
    .end local v11    # "state":I
    .local v16, "state":I
    :goto_c
    move/from16 v11, v16

    const/16 v4, 0x54

    goto :goto_10

    .line 1040
    .end local v16    # "state":I
    .restart local v11    # "state":I
    :pswitch_6
    const/16 v5, 0x2b

    if-ne v3, v4, :cond_16

    goto :goto_d

    :cond_16
    const/16 v27, -0x1

    .line 1041
    .end local v11    # "state":I
    .local v27, "state":I
    :goto_d
    const/4 v4, 0x1

    .line 1042
    .end local v13    # "timeSpecified":Z
    .local v4, "timeSpecified":Z
    move v13, v4

    move/from16 v11, v27

    const/16 v4, 0x54

    goto :goto_10

    .line 1037
    .end local v4    # "timeSpecified":Z
    .end local v27    # "state":I
    .restart local v11    # "state":I
    .restart local v13    # "timeSpecified":Z
    :pswitch_7
    const/16 v5, 0x2b

    const/16 v4, 0x54

    if-ne v3, v4, :cond_17

    goto :goto_e

    :cond_17
    const/16 v30, -0x1

    .line 1038
    .end local v11    # "state":I
    .local v30, "state":I
    :goto_e
    move/from16 v11, v30

    const/16 v4, 0x54

    goto :goto_10

    .line 1034
    .end local v30    # "state":I
    .restart local v11    # "state":I
    :pswitch_8
    const/16 v5, 0x2b

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_18

    add-int/lit8 v4, v11, 0x1

    move/from16 v30, v4

    const/16 v4, 0x54

    goto :goto_f

    :cond_18
    const/16 v4, 0x54

    if-ne v3, v4, :cond_19

    goto :goto_f

    :cond_19
    const/16 v30, -0x1

    .line 1035
    .end local v11    # "state":I
    .restart local v30    # "state":I
    :goto_f
    move/from16 v11, v30

    .line 1065
    .end local v30    # "state":I
    .restart local v11    # "state":I
    :goto_10
    move/from16 v4, v32

    if-ne v11, v4, :cond_1b

    .line 1067
    const/16 v4, 0x2d

    if-ne v3, v4, :cond_1a

    const/16 v16, -0x1

    goto :goto_11

    :cond_1a
    move/from16 v16, v23

    :goto_11
    move/from16 v2, v16

    .end local v2    # "tzmod":I
    .local v16, "tzmod":I
    goto :goto_12

    .line 1065
    .end local v16    # "tzmod":I
    .restart local v2    # "tzmod":I
    :cond_1b
    const/16 v4, 0x2d

    .line 1069
    .end local v3    # "c":C
    .end local v33    # "value":I
    .end local v35    # "m":I
    :goto_12
    move/from16 v4, v34

    move/from16 v5, v36

    goto/16 :goto_2

    .line 986
    .end local v34    # "DAY":I
    .end local v36    # "HOUR":I
    .local v4, "DAY":I
    .restart local v5    # "HOUR":I
    :cond_1c
    move/from16 v34, v4

    move/from16 v36, v5

    .end local v4    # "DAY":I
    .end local v5    # "HOUR":I
    .restart local v34    # "DAY":I
    .restart local v36    # "HOUR":I
    move/from16 v4, v17

    .line 1074
    .end local v17    # "i":I
    .local v4, "i":I
    :goto_13
    const/4 v3, -0x1

    if-eq v11, v3, :cond_26

    if-eq v4, v1, :cond_1d

    move-object/from16 v3, p0

    move/from16 v17, v1

    move/from16 v20, v4

    move/from16 v21, v6

    move/from16 v16, v7

    move/from16 v22, v8

    move/from16 v24, v9

    move/from16 v27, v10

    goto/16 :goto_16

    .line 1077
    :cond_1d
    const/16 v24, 0x0

    aget v3, v12, v24

    .local v3, "year":I
    aget v5, v12, v23

    .local v5, "month":I
    aget v0, v12, v28

    .line 1078
    .local v0, "day":I
    move/from16 v17, v1

    .end local v1    # "len":I
    .local v17, "len":I
    aget v1, v12, v30

    move/from16 v20, v4

    .end local v4    # "i":I
    .local v1, "hour":I
    .local v20, "i":I
    aget v4, v12, v27

    move/from16 v21, v6

    .end local v6    # "MIN":I
    .local v4, "min":I
    .local v21, "MIN":I
    aget v6, v12, v16

    move/from16 v16, v7

    const/16 v31, 0x6

    .end local v7    # "SEC":I
    .local v6, "sec":I
    .local v16, "SEC":I
    aget v7, v12, v31

    .line 1079
    .local v7, "msec":I
    move/from16 v22, v8

    const/16 v32, 0x7

    .end local v8    # "MSEC":I
    .local v22, "MSEC":I
    aget v8, v12, v32

    move/from16 v24, v9

    .end local v9    # "TZHOUR":I
    .local v8, "tzhour":I
    .local v24, "TZHOUR":I
    aget v9, v12, v29

    .line 1080
    .local v9, "tzmin":I
    move/from16 v27, v10

    .end local v10    # "TZMIN":I
    .local v27, "TZMIN":I
    const v10, 0x435e7

    if-gt v3, v10, :cond_25

    move/from16 v10, v23

    if-lt v5, v10, :cond_25

    const/16 v10, 0xc

    if-gt v5, v10, :cond_25

    const/4 v10, 0x1

    if-lt v0, v10, :cond_25

    .line 1082
    invoke-static {v3, v5}, Lorg/mozilla/javascript/NativeDate;->DaysInMonth(II)I

    move-result v10

    if-gt v0, v10, :cond_24

    const/16 v10, 0x18

    if-gt v1, v10, :cond_24

    if-ne v1, v10, :cond_1f

    if-gtz v4, :cond_1e

    if-gtz v6, :cond_1e

    if-gtz v7, :cond_1e

    goto :goto_14

    :cond_1e
    move-object/from16 v3, p0

    goto/16 :goto_16

    :cond_1f
    :goto_14
    const/16 v10, 0x3b

    if-gt v4, v10, :cond_24

    if-gt v6, v10, :cond_24

    const/16 v10, 0x17

    if-gt v8, v10, :cond_24

    const/16 v10, 0x3b

    if-le v9, v10, :cond_20

    .line 1089
    move-object/from16 v3, p0

    goto/16 :goto_16

    .line 1092
    :cond_20
    mul-int v10, v3, v15

    move/from16 v23, v9

    .end local v9    # "tzmin":I
    .local v23, "tzmin":I
    int-to-double v9, v10

    move/from16 v28, v3

    .end local v3    # "year":I
    .local v28, "year":I
    add-int/lit8 v3, v5, -0x1

    move-wide/from16 v37, v9

    int-to-double v9, v3

    move-wide/from16 v39, v9

    int-to-double v9, v0

    move-wide/from16 v41, v9

    int-to-double v9, v1

    move v3, v0

    move/from16 v29, v1

    .end local v0    # "day":I
    .end local v1    # "hour":I
    .local v3, "day":I
    .local v29, "hour":I
    int-to-double v0, v4

    move-wide/from16 v45, v0

    int-to-double v0, v6

    move-wide/from16 v47, v0

    int-to-double v0, v7

    move-wide/from16 v49, v0

    move-wide/from16 v43, v9

    invoke-static/range {v37 .. v50}, Lorg/mozilla/javascript/NativeDate;->date_msecFromDate(DDDDDDD)D

    move-result-wide v0

    .line 1093
    .local v0, "date":D
    const/4 v9, -0x1

    if-ne v8, v9, :cond_22

    .line 1100
    if-eqz v13, :cond_21

    .line 1101
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v9

    int-to-double v9, v9

    move/from16 v25, v3

    move-object/from16 v3, p0

    .end local v3    # "day":I
    .local v25, "day":I
    invoke-static {v3, v0, v1}, Lorg/mozilla/javascript/NativeDate;->DaylightSavingTA(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v30

    add-double v9, v9, v30

    sub-double/2addr v0, v9

    goto :goto_15

    .line 1100
    .end local v25    # "day":I
    .restart local v3    # "day":I
    :cond_21
    move/from16 v25, v3

    move-object/from16 v3, p0

    .end local v3    # "day":I
    .restart local v25    # "day":I
    goto :goto_15

    .line 1104
    .end local v25    # "day":I
    .restart local v3    # "day":I
    :cond_22
    move/from16 v25, v3

    move-object/from16 v3, p0

    .end local v3    # "day":I
    .restart local v25    # "day":I
    mul-int/lit8 v9, v8, 0x3c

    add-int v9, v9, v23

    int-to-double v9, v9

    const-wide v30, 0x40ed4c0000000000L    # 60000.0

    mul-double v9, v9, v30

    move-wide/from16 v30, v0

    .end local v0    # "date":D
    .local v30, "date":D
    int-to-double v0, v2

    mul-double/2addr v9, v0

    sub-double v0, v30, v9

    .line 1107
    .end local v30    # "date":D
    .restart local v0    # "date":D
    :goto_15
    const-wide v9, -0x3cc14df73d240000L    # -8.64E15

    cmpg-double v9, v0, v9

    if-ltz v9, :cond_27

    const-wide v9, 0x433eb208c2dc0000L    # 8.64E15

    cmpl-double v9, v0, v9

    if-lez v9, :cond_23

    goto :goto_16

    .line 1108
    :cond_23
    return-wide v0

    .line 1082
    .end local v23    # "tzmin":I
    .end local v25    # "day":I
    .end local v28    # "year":I
    .end local v29    # "hour":I
    .local v0, "day":I
    .restart local v1    # "hour":I
    .local v3, "year":I
    .restart local v9    # "tzmin":I
    :cond_24
    move/from16 v25, v0

    move/from16 v29, v1

    move/from16 v28, v3

    move/from16 v23, v9

    move-object/from16 v3, p0

    .end local v0    # "day":I
    .end local v1    # "hour":I
    .end local v3    # "year":I
    .end local v9    # "tzmin":I
    .restart local v23    # "tzmin":I
    .restart local v25    # "day":I
    .restart local v28    # "year":I
    .restart local v29    # "hour":I
    goto :goto_16

    .line 1080
    .end local v23    # "tzmin":I
    .end local v25    # "day":I
    .end local v28    # "year":I
    .end local v29    # "hour":I
    .restart local v0    # "day":I
    .restart local v1    # "hour":I
    .restart local v3    # "year":I
    .restart local v9    # "tzmin":I
    :cond_25
    move/from16 v25, v0

    move/from16 v29, v1

    move/from16 v28, v3

    move/from16 v23, v9

    move-object/from16 v3, p0

    .end local v0    # "day":I
    .end local v1    # "hour":I
    .end local v3    # "year":I
    .end local v9    # "tzmin":I
    .restart local v23    # "tzmin":I
    .restart local v25    # "day":I
    .restart local v28    # "year":I
    .restart local v29    # "hour":I
    goto :goto_16

    .line 1074
    .end local v5    # "month":I
    .end local v16    # "SEC":I
    .end local v17    # "len":I
    .end local v20    # "i":I
    .end local v21    # "MIN":I
    .end local v22    # "MSEC":I
    .end local v23    # "tzmin":I
    .end local v24    # "TZHOUR":I
    .end local v25    # "day":I
    .end local v27    # "TZMIN":I
    .end local v28    # "year":I
    .end local v29    # "hour":I
    .local v1, "len":I
    .local v4, "i":I
    .local v6, "MIN":I
    .local v7, "SEC":I
    .local v8, "MSEC":I
    .local v9, "TZHOUR":I
    .restart local v10    # "TZMIN":I
    :cond_26
    move-object/from16 v3, p0

    move/from16 v17, v1

    move/from16 v20, v4

    move/from16 v21, v6

    move/from16 v16, v7

    move/from16 v22, v8

    move/from16 v24, v9

    move/from16 v27, v10

    .line 1112
    .end local v1    # "len":I
    .end local v4    # "i":I
    .end local v6    # "MIN":I
    .end local v7    # "SEC":I
    .end local v8    # "MSEC":I
    .end local v9    # "TZHOUR":I
    .end local v10    # "TZMIN":I
    .restart local v16    # "SEC":I
    .restart local v17    # "len":I
    .restart local v20    # "i":I
    .restart local v21    # "MIN":I
    .restart local v22    # "MSEC":I
    .restart local v24    # "TZHOUR":I
    .restart local v27    # "TZMIN":I
    :cond_27
    :goto_16
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    return-wide v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_0
        0x7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :array_0
    .array-data 4
        0x7b2
        0x1
        0x1
        0x0
        0x0
        0x0
        0x0
        -0x1
        -0x1
    .end array-data
.end method

.method private static toLocale_helper(Lorg/mozilla/javascript/Context;DI[Ljava/lang/Object;)Ljava/lang/String;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "t"    # D
    .param p3, "methodId"    # I
    .param p4, "args"    # [Ljava/lang/Object;

    .line 1428
    const/16 v0, 0xc8

    packed-switch p3, :pswitch_data_0

    .line 1448
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 1443
    :pswitch_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    if-lt v1, v0, :cond_0

    .line 1444
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatterES6:Ljava/time/format/DateTimeFormatter;

    goto :goto_0

    .line 1445
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateFormatter:Ljava/time/format/DateTimeFormatter;

    :goto_0
    nop

    .line 1446
    .local v0, "formatter":Ljava/time/format/DateTimeFormatter;
    goto :goto_3

    .line 1437
    .end local v0    # "formatter":Ljava/time/format/DateTimeFormatter;
    :pswitch_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    if-lt v1, v0, :cond_1

    .line 1438
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

    goto :goto_1

    .line 1439
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeTimeFormatter:Ljava/time/format/DateTimeFormatter;

    :goto_1
    nop

    .line 1440
    .restart local v0    # "formatter":Ljava/time/format/DateTimeFormatter;
    goto :goto_3

    .line 1431
    .end local v0    # "formatter":Ljava/time/format/DateTimeFormatter;
    :pswitch_2
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    if-lt v1, v0, :cond_2

    .line 1432
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatterES6:Ljava/time/format/DateTimeFormatter;

    goto :goto_2

    .line 1433
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/NativeDate;->localeDateTimeFormatter:Ljava/time/format/DateTimeFormatter;

    :goto_2
    nop

    .line 1434
    .restart local v0    # "formatter":Ljava/time/format/DateTimeFormatter;
    nop

    .line 1451
    :goto_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1452
    .local v1, "languageTags":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v2, p4

    if-eqz v2, :cond_5

    .line 1456
    const/4 v2, 0x0

    aget-object v3, p4, v2

    instance-of v3, v3, Lorg/mozilla/javascript/NativeArray;

    if-eqz v3, :cond_4

    .line 1457
    aget-object v2, p4, v2

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    .line 1458
    .local v2, "array":Lorg/mozilla/javascript/NativeArray;
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1459
    .local v4, "languageTag":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1460
    .end local v4    # "languageTag":Ljava/lang/Object;
    goto :goto_4

    .line 1461
    .end local v2    # "array":Lorg/mozilla/javascript/NativeArray;
    :cond_3
    goto :goto_5

    .line 1462
    :cond_4
    aget-object v2, p4, v2

    invoke-static {v2}, Lorg/mozilla/javascript/Context;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1466
    :cond_5
    :goto_5
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1467
    .local v2, "availableLocales":Ljava/util/List;, "Ljava/util/List<Ljava/util/Locale;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1468
    .local v4, "languageTag":Ljava/lang/String;
    invoke-static {v4}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v5

    .line 1469
    .local v5, "locale":Ljava/util/Locale;
    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1470
    invoke-virtual {v0, v5}, Ljava/time/format/DateTimeFormatter;->withLocale(Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 1471
    goto :goto_7

    .line 1473
    .end local v4    # "languageTag":Ljava/lang/String;
    .end local v5    # "locale":Ljava/util/Locale;
    :cond_6
    goto :goto_6

    .line 1475
    :cond_7
    :goto_7
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/TimeZone;->toZoneId()Ljava/time/ZoneId;

    move-result-object v3

    .line 1476
    .local v3, "zoneid":Ljava/time/ZoneId;
    double-to-long v4, p1

    invoke-static {v4, v5}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v4

    .line 1478
    .local v4, "formatted":Ljava/lang/String;
    const-string/jumbo v5, "\u202f"

    const-string v6, " "

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    return-object v5

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 271
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    sget-object v4, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 272
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    return-object v4

    .line 274
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v4

    .line 275
    .local v4, "id":I
    const/4 v5, 0x0

    const/4 v6, 0x0

    sparse-switch v4, :sswitch_data_0

    .line 351
    move-object/from16 v11, p3

    const-class v5, Lorg/mozilla/javascript/NativeDate;

    invoke-static {v2, v5, v0}, Lorg/mozilla/javascript/NativeDate;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/NativeDate;

    .line 352
    .local v5, "realThis":Lorg/mozilla/javascript/NativeDate;
    iget-wide v7, v5, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 354
    .local v7, "t":D
    const-string v9, "Invalid Date"

    const-wide v12, 0x409db00000000000L    # 1900.0

    packed-switch v4, :pswitch_data_0

    .line 523
    new-instance v6, Ljava/lang/IllegalArgumentException;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 332
    .end local v5    # "realThis":Lorg/mozilla/javascript/NativeDate;
    .end local v7    # "t":D
    :sswitch_0
    invoke-static/range {p2 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 333
    .local v7, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v8, v3

    if-lez v8, :cond_1

    aget-object v6, v3, v6

    goto :goto_0

    :cond_1
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 334
    .local v6, "arg0":Ljava/lang/Object;
    :goto_0
    instance-of v8, v6, Ljava/lang/CharSequence;

    if-eqz v8, :cond_2

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 335
    .local v5, "hint":Ljava/lang/String;
    :cond_2
    const/4 v8, 0x0

    .line 336
    .local v8, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string/jumbo v9, "string"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    const-string v9, "default"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_1

    .line 338
    :cond_3
    const-string v9, "number"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 339
    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->NumberClass:Ljava/lang/Class;

    goto :goto_2

    .line 337
    :cond_4
    :goto_1
    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    .line 341
    :cond_5
    :goto_2
    if-eqz v8, :cond_6

    .line 346
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->getDefaultValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    return-object v9

    .line 342
    :cond_6
    nop

    .line 343
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 342
    const-string v10, "msg.invalid.toprimitive.hint"

    invoke-static {v10, v9}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v9

    throw v9

    .line 298
    .end local v5    # "hint":Ljava/lang/String;
    .end local v6    # "arg0":Ljava/lang/Object;
    .end local v7    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :sswitch_1
    const-string/jumbo v6, "toISOString"

    .line 300
    .local v6, "toISOString":Ljava/lang/String;
    invoke-static/range {p2 .. p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 301
    .restart local v7    # "o":Lorg/mozilla/javascript/Scriptable;
    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->NumberClass:Ljava/lang/Class;

    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->toPrimitive(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    .line 302
    .local v8, "tv":Ljava/lang/Object;
    instance-of v9, v8, Ljava/lang/Number;

    if-eqz v9, :cond_8

    .line 303
    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v9

    .line 304
    .local v9, "d":D
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_7

    invoke-static {v9, v10}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 305
    :cond_7
    return-object v5

    .line 308
    .end local v9    # "d":D
    :cond_8
    const-string/jumbo v5, "toISOString"

    invoke-static {v7, v5}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 309
    .local v9, "toISO":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeDate;->NOT_FOUND:Ljava/lang/Object;

    if-eq v9, v10, :cond_b

    .line 315
    instance-of v10, v9, Lorg/mozilla/javascript/Callable;

    if-eqz v10, :cond_a

    .line 322
    move-object v5, v9

    check-cast v5, Lorg/mozilla/javascript/Callable;

    sget-object v10, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    move-object/from16 v11, p3

    invoke-interface {v5, v1, v11, v7, v10}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 323
    .local v5, "result":Ljava/lang/Object;
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->isPrimitive(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 328
    return-object v5

    .line 324
    :cond_9
    nop

    .line 326
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 324
    const-string v12, "msg.toisostring.must.return.primitive"

    invoke-static {v12, v10}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 316
    .end local v5    # "result":Ljava/lang/Object;
    :cond_a
    move-object/from16 v11, p3

    .line 319
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 320
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v5, v10, v12}, [Ljava/lang/Object;

    move-result-object v5

    .line 316
    const-string v10, "msg.isnt.function.in"

    invoke-static {v10, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 310
    :cond_b
    move-object/from16 v11, p3

    .line 313
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v5, v10}, [Ljava/lang/Object;

    move-result-object v5

    .line 310
    const-string v10, "msg.function.not.found.in"

    invoke-static {v10, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 292
    .end local v6    # "toISOString":Ljava/lang/String;
    .end local v7    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "tv":Ljava/lang/Object;
    .end local v9    # "toISO":Ljava/lang/Object;
    :sswitch_2
    move-object/from16 v11, p3

    if-eqz v2, :cond_c

    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v5

    const/4 v7, 0x2

    invoke-static {v1, v5, v6, v7}, Lorg/mozilla/javascript/NativeDate;->date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 293
    :cond_c
    invoke-static {v1, v3}, Lorg/mozilla/javascript/NativeDate;->jsConstructor(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 286
    :sswitch_3
    move-object/from16 v11, p3

    invoke-static {v3}, Lorg/mozilla/javascript/NativeDate;->jsStaticFunction_UTC([Ljava/lang/Object;)D

    move-result-wide v5

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 281
    :sswitch_4
    move-object/from16 v11, p3

    invoke-static {v3, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v5

    .line 282
    .local v5, "dataStr":Ljava/lang/String;
    invoke-static {v1, v5}, Lorg/mozilla/javascript/NativeDate;->date_parseString(Lorg/mozilla/javascript/Context;Ljava/lang/String;)D

    move-result-wide v6

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 277
    .end local v5    # "dataStr":Ljava/lang/String;
    :sswitch_5
    move-object/from16 v11, p3

    invoke-static {}, Lorg/mozilla/javascript/NativeDate;->now()D

    move-result-wide v5

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v5

    return-object v5

    .line 516
    .local v5, "realThis":Lorg/mozilla/javascript/NativeDate;
    .local v7, "t":D
    :pswitch_0
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_d

    .line 517
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->js_toISOString(D)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 519
    :cond_d
    const-string v9, "msg.invalid.date"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v9, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 520
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v9

    throw v9

    .line 493
    .end local v6    # "msg":Ljava/lang/String;
    :pswitch_1
    invoke-static {v3, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v9

    .line 495
    .local v9, "year":D
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_11

    invoke-static {v9, v10}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v6

    if-eqz v6, :cond_e

    goto :goto_5

    .line 498
    :cond_e
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 499
    const-wide/16 v6, 0x0

    .end local v7    # "t":D
    .local v6, "t":D
    goto :goto_3

    .line 501
    .end local v6    # "t":D
    .restart local v7    # "t":D
    :cond_f
    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v6

    .line 504
    .end local v7    # "t":D
    .restart local v6    # "t":D
    :goto_3
    const-wide/16 v14, 0x0

    cmpl-double v8, v9, v14

    if-ltz v8, :cond_10

    const-wide v14, 0x4058c00000000000L    # 99.0

    cmpg-double v8, v9, v14

    if-gtz v8, :cond_10

    add-double/2addr v9, v12

    move-wide v12, v9

    goto :goto_4

    .line 506
    :cond_10
    move-wide v12, v9

    .end local v9    # "year":D
    .local v12, "year":D
    :goto_4
    invoke-static {v6, v7}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v8

    int-to-double v14, v8

    invoke-static {v6, v7}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v8

    int-to-double v8, v8

    move-wide/from16 v16, v8

    invoke-static/range {v12 .. v17}, Lorg/mozilla/javascript/NativeDate;->MakeDay(DDD)D

    move-result-wide v8

    .line 507
    .local v8, "day":D
    invoke-static {v6, v7}, Lorg/mozilla/javascript/NativeDate;->TimeWithinDay(D)D

    move-result-wide v14

    invoke-static {v8, v9, v14, v15}, Lorg/mozilla/javascript/NativeDate;->MakeDate(DD)D

    move-result-wide v6

    .line 508
    invoke-static {v1, v6, v7}, Lorg/mozilla/javascript/NativeDate;->internalUTC(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v6

    .line 509
    invoke-static {v6, v7}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v6

    goto :goto_6

    .line 496
    .end local v6    # "t":D
    .end local v8    # "day":D
    .end local v12    # "year":D
    .restart local v7    # "t":D
    .restart local v9    # "year":D
    :cond_11
    :goto_5
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    .line 512
    .end local v7    # "t":D
    .end local v9    # "year":D
    .restart local v6    # "t":D
    :goto_6
    iput-wide v6, v5, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 513
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v8

    return-object v8

    .line 487
    .end local v6    # "t":D
    .restart local v7    # "t":D
    :pswitch_2
    invoke-static {v1, v7, v8, v3, v4}, Lorg/mozilla/javascript/NativeDate;->makeDate(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D

    move-result-wide v6

    .line 488
    .end local v7    # "t":D
    .restart local v6    # "t":D
    iput-wide v6, v5, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 489
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v8

    return-object v8

    .line 477
    .end local v6    # "t":D
    .restart local v7    # "t":D
    :pswitch_3
    invoke-static {v1, v7, v8, v3, v4}, Lorg/mozilla/javascript/NativeDate;->makeTime(Lorg/mozilla/javascript/Context;D[Ljava/lang/Object;I)D

    move-result-wide v6

    .line 478
    .end local v7    # "t":D
    .restart local v6    # "t":D
    iput-wide v6, v5, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 479
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v8

    return-object v8

    .line 465
    .end local v6    # "t":D
    .restart local v7    # "t":D
    :pswitch_4
    invoke-static {v3, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v9

    invoke-static {v9, v10}, Lorg/mozilla/javascript/NativeDate;->TimeClip(D)D

    move-result-wide v6

    .line 466
    .end local v7    # "t":D
    .restart local v6    # "t":D
    iput-wide v6, v5, Lorg/mozilla/javascript/NativeDate;->date:D

    .line 467
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v8

    return-object v8

    .line 459
    .end local v6    # "t":D
    .restart local v7    # "t":D
    :pswitch_5
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_12

    .line 460
    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v9

    sub-double v9, v7, v9

    const-wide v12, 0x40ed4c0000000000L    # 60000.0

    div-double v7, v9, v12

    .line 462
    :cond_12
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 452
    :pswitch_6
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_14

    .line 453
    const/16 v6, 0x1b

    if-ne v4, v6, :cond_13

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 454
    :cond_13
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->msFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 456
    :cond_14
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 444
    :pswitch_7
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_16

    .line 445
    const/16 v6, 0x19

    if-ne v4, v6, :cond_15

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 446
    :cond_15
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->SecFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 448
    :cond_16
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 436
    :pswitch_8
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_18

    .line 437
    const/16 v6, 0x17

    if-ne v4, v6, :cond_17

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 438
    :cond_17
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->MinFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 440
    :cond_18
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 428
    :pswitch_9
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1a

    .line 429
    const/16 v6, 0x15

    if-ne v4, v6, :cond_19

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 430
    :cond_19
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->HourFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 432
    :cond_1a
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 420
    :pswitch_a
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1c

    .line 421
    const/16 v6, 0x13

    if-ne v4, v6, :cond_1b

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 422
    :cond_1b
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->WeekDay(D)I

    move-result v6

    int-to-double v7, v6

    .line 424
    :cond_1c
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 412
    :pswitch_b
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_1e

    .line 413
    const/16 v6, 0x11

    if-ne v4, v6, :cond_1d

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 414
    :cond_1d
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->DateFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 416
    :cond_1e
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 404
    :pswitch_c
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_20

    .line 405
    const/16 v6, 0xf

    if-ne v4, v6, :cond_1f

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 406
    :cond_1f
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->MonthFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 408
    :cond_20
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 387
    :pswitch_d
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_23

    .line 388
    const/16 v6, 0xe

    if-eq v4, v6, :cond_21

    invoke-static {v1, v7, v8}, Lorg/mozilla/javascript/NativeDate;->LocalTime(Lorg/mozilla/javascript/Context;D)D

    move-result-wide v7

    .line 389
    :cond_21
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->YearFromTime(D)I

    move-result v6

    int-to-double v7, v6

    .line 390
    const/16 v6, 0xc

    if-ne v4, v6, :cond_23

    .line 391
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v6

    if-eqz v6, :cond_22

    .line 392
    cmpg-double v6, v12, v7

    if-gtz v6, :cond_23

    const-wide v9, 0x409f400000000000L    # 2000.0

    cmpg-double v6, v7, v9

    if-gez v6, :cond_23

    .line 393
    sub-double/2addr v7, v12

    goto :goto_7

    .line 396
    :cond_22
    sub-double/2addr v7, v12

    .line 400
    :cond_23
    :goto_7
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 382
    :pswitch_e
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 378
    :pswitch_f
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(D)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "(new Date("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "))"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 372
    :pswitch_10
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_24

    .line 373
    invoke-static {v7, v8}, Lorg/mozilla/javascript/NativeDate;->js_toUTCString(D)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 375
    :cond_24
    return-object v9

    .line 366
    :pswitch_11
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_25

    .line 367
    invoke-static {v1, v7, v8, v4, v3}, Lorg/mozilla/javascript/NativeDate;->toLocale_helper(Lorg/mozilla/javascript/Context;DI[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 369
    :cond_25
    return-object v9

    .line 358
    :pswitch_12
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_26

    .line 359
    invoke-static {v1, v7, v8, v4}, Lorg/mozilla/javascript/NativeDate;->date_format(Lorg/mozilla/javascript/Context;DI)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 361
    :cond_26
    return-object v9

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3 -> :sswitch_5
        -0x2 -> :sswitch_4
        -0x1 -> :sswitch_3
        0x1 -> :sswitch_2
        0x2f -> :sswitch_1
        0x30 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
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
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 59
    sget-object v2, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v4, "now"

    const/4 v5, 0x0

    const/4 v3, -0x3

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v1, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 60
    move-object v7, v1

    .end local v1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v7, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    sget-object v8, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v10, "parse"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 61
    sget-object v8, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    const-string v10, "UTC"

    const/4 v11, 0x7

    const/4 v9, -0x1

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeDate;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 62
    invoke-super {p0, v7}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 63
    return-void
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1771
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "getMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_1
    const-string/jumbo v0, "setYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_2
    const-string/jumbo v0, "setTime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_3
    const-string/jumbo v0, "setDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "getMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "getHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_6
    const-string/jumbo v0, "setUTCDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_7
    const-string/jumbo v0, "setUTCSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "getMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_9
    const-string/jumbo v0, "toLocaleTimeString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_a
    const-string/jumbo v0, "setMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_b
    const-string/jumbo v0, "setHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_c
    const-string/jumbo v0, "toLocaleDateString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "getUTCSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_e
    const-string/jumbo v0, "toISOString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    goto/16 :goto_1

    :sswitch_f
    const-string/jumbo v0, "setUTCMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "getUTCDay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "getUTCFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_12
    const-string/jumbo v0, "setSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_13
    const-string/jumbo v0, "toUTCString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_14
    const-string/jumbo v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "getUTCMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "getUTCDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "getYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "getTime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "getDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1a
    const-string/jumbo v0, "setMinutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "getTimezoneOffset"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_1c
    const-string/jumbo v0, "toJSON"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "getFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "getUTCMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "getUTCHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_20
    const-string/jumbo v0, "setUTCFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_21
    const-string/jumbo v0, "setFullYear"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_22
    const-string/jumbo v0, "setUTCMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_23
    const-string/jumbo v0, "setUTCMonth"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_24
    const-string/jumbo v0, "setUTCHours"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "getDay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "getSeconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto :goto_1

    :sswitch_27
    const-string/jumbo v0, "toTimeString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_28
    const-string/jumbo v0, "toGMTString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2f

    goto :goto_1

    :sswitch_29
    const-string/jumbo v0, "toDateString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_2a
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2b
    const-string/jumbo v0, "setMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto :goto_1

    :sswitch_2c
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2d
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_2e
    const-string v0, "getUTCMilliseconds"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_2f
    const-string/jumbo v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1917
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 1914
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x8

    .line 1915
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1911
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x2f

    .line 1912
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1908
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x2e

    .line 1909
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1905
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x2d

    .line 1906
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1902
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x2c

    .line 1903
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1899
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x2b

    .line 1900
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1896
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x2a

    .line 1897
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1893
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x29

    .line 1894
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1890
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x28

    .line 1891
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1887
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x27

    .line 1888
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1884
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x26

    .line 1885
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1881
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x25

    .line 1882
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1878
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x24

    .line 1879
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1875
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x23

    .line 1876
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1872
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x22

    .line 1873
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1869
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x21

    .line 1870
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1866
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x20

    .line 1867
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1863
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x1f

    .line 1864
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1860
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x1e

    .line 1861
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1857
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0x1d

    .line 1858
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1854
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0x1c

    .line 1855
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1851
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0x1b

    .line 1852
    .restart local v0    # "id":I
    goto :goto_2

    .line 1848
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0x1a

    .line 1849
    .restart local v0    # "id":I
    goto :goto_2

    .line 1845
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0x19

    .line 1846
    .restart local v0    # "id":I
    goto :goto_2

    .line 1842
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0x18

    .line 1843
    .restart local v0    # "id":I
    goto :goto_2

    .line 1839
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0x17

    .line 1840
    .restart local v0    # "id":I
    goto :goto_2

    .line 1836
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0x16

    .line 1837
    .restart local v0    # "id":I
    goto :goto_2

    .line 1833
    .end local v0    # "id":I
    :pswitch_1b
    const/16 v0, 0x15

    .line 1834
    .restart local v0    # "id":I
    goto :goto_2

    .line 1830
    .end local v0    # "id":I
    :pswitch_1c
    const/16 v0, 0x14

    .line 1831
    .restart local v0    # "id":I
    goto :goto_2

    .line 1827
    .end local v0    # "id":I
    :pswitch_1d
    const/16 v0, 0x13

    .line 1828
    .restart local v0    # "id":I
    goto :goto_2

    .line 1824
    .end local v0    # "id":I
    :pswitch_1e
    const/16 v0, 0x12

    .line 1825
    .restart local v0    # "id":I
    goto :goto_2

    .line 1821
    .end local v0    # "id":I
    :pswitch_1f
    const/16 v0, 0x11

    .line 1822
    .restart local v0    # "id":I
    goto :goto_2

    .line 1818
    .end local v0    # "id":I
    :pswitch_20
    const/16 v0, 0x10

    .line 1819
    .restart local v0    # "id":I
    goto :goto_2

    .line 1815
    .end local v0    # "id":I
    :pswitch_21
    const/16 v0, 0xf

    .line 1816
    .restart local v0    # "id":I
    goto :goto_2

    .line 1812
    .end local v0    # "id":I
    :pswitch_22
    const/16 v0, 0xe

    .line 1813
    .restart local v0    # "id":I
    goto :goto_2

    .line 1809
    .end local v0    # "id":I
    :pswitch_23
    const/16 v0, 0xd

    .line 1810
    .restart local v0    # "id":I
    goto :goto_2

    .line 1806
    .end local v0    # "id":I
    :pswitch_24
    const/16 v0, 0xc

    .line 1807
    .restart local v0    # "id":I
    goto :goto_2

    .line 1803
    .end local v0    # "id":I
    :pswitch_25
    const/16 v0, 0xb

    .line 1804
    .restart local v0    # "id":I
    goto :goto_2

    .line 1800
    .end local v0    # "id":I
    :pswitch_26
    const/16 v0, 0xa

    .line 1801
    .restart local v0    # "id":I
    goto :goto_2

    .line 1797
    .end local v0    # "id":I
    :pswitch_27
    const/16 v0, 0x9

    .line 1798
    .restart local v0    # "id":I
    goto :goto_2

    .line 1794
    .end local v0    # "id":I
    :pswitch_28
    const/16 v0, 0x8

    .line 1795
    .restart local v0    # "id":I
    goto :goto_2

    .line 1791
    .end local v0    # "id":I
    :pswitch_29
    const/4 v0, 0x7

    .line 1792
    .restart local v0    # "id":I
    goto :goto_2

    .line 1788
    .end local v0    # "id":I
    :pswitch_2a
    const/4 v0, 0x6

    .line 1789
    .restart local v0    # "id":I
    goto :goto_2

    .line 1785
    .end local v0    # "id":I
    :pswitch_2b
    const/4 v0, 0x5

    .line 1786
    .restart local v0    # "id":I
    goto :goto_2

    .line 1782
    .end local v0    # "id":I
    :pswitch_2c
    const/4 v0, 0x4

    .line 1783
    .restart local v0    # "id":I
    goto :goto_2

    .line 1779
    .end local v0    # "id":I
    :pswitch_2d
    const/4 v0, 0x3

    .line 1780
    .restart local v0    # "id":I
    goto :goto_2

    .line 1776
    .end local v0    # "id":I
    :pswitch_2e
    const/4 v0, 0x2

    .line 1777
    .restart local v0    # "id":I
    goto :goto_2

    .line 1773
    .end local v0    # "id":I
    :pswitch_2f
    const/4 v0, 0x1

    .line 1774
    .restart local v0    # "id":I
    nop

    .line 1920
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_2f
        -0x72667460 -> :sswitch_2e
        -0x6a2ea58a -> :sswitch_2d
        -0x69e9ad94 -> :sswitch_2c
        -0x63b0786c -> :sswitch_2b
        -0x5ead2806 -> :sswitch_2a
        -0x5dcf71c6 -> :sswitch_29
        -0x4f0bee3c -> :sswitch_28
        -0x4e3d21e7 -> :sswitch_27
        -0x4cc579b7 -> :sswitch_26
        -0x4a77cb9a -> :sswitch_25
        -0x3d78e5b3 -> :sswitch_24
        -0x3d328a42 -> :sswitch_23
        -0x3b8fdaec -> :sswitch_22
        -0x3a152212 -> :sswitch_21
        -0x3a09c492 -> :sswitch_20
        -0x383146bf -> :sswitch_1f
        -0x37eaeb4e -> :sswitch_1e
        -0x34cd831e -> :sswitch_1d
        -0x33cec21d -> :sswitch_1c
        -0x1d6e391e -> :sswitch_1b
        -0xf4859e3 -> :sswitch_1a
        -0x481a7dc -> :sswitch_19
        -0x47a44bd -> :sswitch_18
        -0x4780f4d -> :sswitch_17
        -0x1d210c4 -> :sswitch_16
        0xce64a91 -> :sswitch_15
        0xdce0328 -> :sswitch_14
        0x20906e9a -> :sswitch_13
        0x26abd3bd -> :sswitch_12
        0x2f90c7fa -> :sswitch_11
        0x317d5a4e -> :sswitch_10
        0x3b0a989d -> :sswitch_f
        0x4044d4bb -> :sswitch_e
        0x42da7831 -> :sswitch_d
        0x45517ff4 -> :sswitch_c
        0x531987cd -> :sswitch_b
        0x535fe33e -> :sswitch_a
        0x54e3cfd3 -> :sswitch_9
        0x66068c88 -> :sswitch_8
        0x70fec63d -> :sswitch_7
        0x719f3cb0 -> :sswitch_6
        0x748b6d59 -> :sswitch_5
        0x74d1c8ca -> :sswitch_4
        0x76491f30 -> :sswitch_3
        0x7650824f -> :sswitch_2
        0x7652b7bf -> :sswitch_1
        0x7d4658a9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 1925
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->TO_PRIMITIVE:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1926
    const/16 v0, 0x30

    return v0

    .line 1928
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 44
    const-string v0, "Date"

    return-object v0
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 49
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez p1, :cond_0

    sget-object p1, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    .line 50
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getJSTimeValue()D
    .locals 2

    .line 54
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeDate;->date:D

    return-wide v0
.end method

.method protected initPrototypeId(I)V
    .locals 6
    .param p1, "id"    # I

    .line 69
    packed-switch p1, :pswitch_data_0

    .line 263
    move v2, p1

    .end local p1    # "id":I
    .local v2, "id":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 259
    .end local v2    # "id":I
    .restart local p1    # "id":I
    :pswitch_0
    sget-object v1, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    sget-object v3, Lorg/mozilla/javascript/SymbolKey;->TO_PRIMITIVE:Lorg/mozilla/javascript/SymbolKey;

    const-string v4, "[Symbol.toPrimitive]"

    const/4 v5, 0x1

    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeDate;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 261
    return-void

    .line 255
    .end local v2    # "id":I
    .restart local p1    # "id":I
    :pswitch_1
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 256
    .local p1, "arity":I
    const-string/jumbo v1, "toJSON"

    .line 257
    .local v1, "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 251
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 252
    .local p1, "arity":I
    const-string/jumbo v1, "toISOString"

    .line 253
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 247
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_3
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 248
    .local p1, "arity":I
    const-string/jumbo v1, "setYear"

    .line 249
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 243
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_4
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x3

    .line 244
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCFullYear"

    .line 245
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 239
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_5
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x3

    .line 240
    .local p1, "arity":I
    const-string/jumbo v1, "setFullYear"

    .line 241
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 235
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_6
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x2

    .line 236
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCMonth"

    .line 237
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 231
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_7
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x2

    .line 232
    .local p1, "arity":I
    const-string/jumbo v1, "setMonth"

    .line 233
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 227
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_8
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 228
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCDate"

    .line 229
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 223
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_9
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 224
    .local p1, "arity":I
    const-string/jumbo v1, "setDate"

    .line 225
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 219
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_a
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x4

    .line 220
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCHours"

    .line 221
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 215
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_b
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x4

    .line 216
    .local p1, "arity":I
    const-string/jumbo v1, "setHours"

    .line 217
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 211
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_c
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x3

    .line 212
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCMinutes"

    .line 213
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 207
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_d
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x3

    .line 208
    .local p1, "arity":I
    const-string/jumbo v1, "setMinutes"

    .line 209
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 203
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_e
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x2

    .line 204
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCSeconds"

    .line 205
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 199
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_f
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x2

    .line 200
    .local p1, "arity":I
    const-string/jumbo v1, "setSeconds"

    .line 201
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 195
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_10
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 196
    .local p1, "arity":I
    const-string/jumbo v1, "setUTCMilliseconds"

    .line 197
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 191
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_11
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 192
    .local p1, "arity":I
    const-string/jumbo v1, "setMilliseconds"

    .line 193
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 187
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_12
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x1

    .line 188
    .local p1, "arity":I
    const-string/jumbo v1, "setTime"

    .line 189
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 183
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_13
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 184
    .local p1, "arity":I
    const-string v1, "getTimezoneOffset"

    .line 185
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 179
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_14
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 180
    .local p1, "arity":I
    const-string v1, "getUTCMilliseconds"

    .line 181
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 175
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_15
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 176
    .local p1, "arity":I
    const-string v1, "getMilliseconds"

    .line 177
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 171
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_16
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 172
    .local p1, "arity":I
    const-string v1, "getUTCSeconds"

    .line 173
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 167
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_17
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 168
    .local p1, "arity":I
    const-string v1, "getSeconds"

    .line 169
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 163
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_18
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 164
    .local p1, "arity":I
    const-string v1, "getUTCMinutes"

    .line 165
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 159
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_19
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 160
    .local p1, "arity":I
    const-string v1, "getMinutes"

    .line 161
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 155
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1a
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 156
    .local p1, "arity":I
    const-string v1, "getUTCHours"

    .line 157
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 151
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1b
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 152
    .local p1, "arity":I
    const-string v1, "getHours"

    .line 153
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 147
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1c
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 148
    .local p1, "arity":I
    const-string v1, "getUTCDay"

    .line 149
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 143
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1d
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 144
    .local p1, "arity":I
    const-string v1, "getDay"

    .line 145
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 139
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1e
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 140
    .local p1, "arity":I
    const-string v1, "getUTCDate"

    .line 141
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 135
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_1f
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 136
    .local p1, "arity":I
    const-string v1, "getDate"

    .line 137
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 131
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_20
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 132
    .local p1, "arity":I
    const-string v1, "getUTCMonth"

    .line 133
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 127
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_21
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 128
    .local p1, "arity":I
    const-string v1, "getMonth"

    .line 129
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 123
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_22
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 124
    .local p1, "arity":I
    const-string v1, "getUTCFullYear"

    .line 125
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 119
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_23
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 120
    .local p1, "arity":I
    const-string v1, "getFullYear"

    .line 121
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 115
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_24
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 116
    .local p1, "arity":I
    const-string v1, "getYear"

    .line 117
    .restart local v1    # "s":Ljava/lang/String;
    goto/16 :goto_0

    .line 111
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_25
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 112
    .local p1, "arity":I
    const-string v1, "getTime"

    .line 113
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 107
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_26
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 108
    .local p1, "arity":I
    const-string/jumbo v1, "valueOf"

    .line 109
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 103
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_27
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 104
    .local p1, "arity":I
    const-string/jumbo v1, "toSource"

    .line 105
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 99
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_28
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 100
    .local p1, "arity":I
    const-string/jumbo v1, "toUTCString"

    .line 101
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 95
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_29
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 96
    .local p1, "arity":I
    const-string/jumbo v1, "toLocaleDateString"

    .line 97
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 91
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2a
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 92
    .local p1, "arity":I
    const-string/jumbo v1, "toLocaleTimeString"

    .line 93
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 87
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2b
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 88
    .local p1, "arity":I
    const-string/jumbo v1, "toLocaleString"

    .line 89
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 83
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2c
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 84
    .local p1, "arity":I
    const-string/jumbo v1, "toDateString"

    .line 85
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 79
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2d
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 80
    .local p1, "arity":I
    const-string/jumbo v1, "toTimeString"

    .line 81
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 75
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2e
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x0

    .line 76
    .local p1, "arity":I
    const-string/jumbo v1, "toString"

    .line 77
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 71
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "id":I
    .local p1, "id":I
    :pswitch_2f
    move-object v0, p0

    move v2, p1

    .end local p1    # "id":I
    .restart local v2    # "id":I
    const/4 p1, 0x7

    .line 72
    .local p1, "arity":I
    const-string v1, "constructor"

    .line 73
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 265
    :goto_0
    sget-object v3, Lorg/mozilla/javascript/NativeDate;->DATE_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v3, v2, v1, p1}, Lorg/mozilla/javascript/NativeDate;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 266
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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
