.class public final enum Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
.super Ljava/lang/Enum;
.source "ExtractorLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/schabi/newpipe/extractor/utils/ExtractorLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Level"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

.field public static final enum DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

.field public static final enum ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

.field public static final enum WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 33
    new-instance v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const-string v1, "DEBUG"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    new-instance v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const-string v1, "WARN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    new-instance v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    const-string v1, "ERROR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->DEBUG:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    sget-object v1, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->WARN:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    sget-object v2, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->ERROR:Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    filled-new-array {v0, v1, v2}, [Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    move-result-object v0

    sput-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->$VALUES:[Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 33
    const-class v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    return-object v0
.end method

.method public static values()[Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;
    .locals 1

    .line 33
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->$VALUES:[Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    invoke-virtual {v0}, [Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/schabi/newpipe/extractor/utils/ExtractorLogger$Level;

    return-object v0
.end method
