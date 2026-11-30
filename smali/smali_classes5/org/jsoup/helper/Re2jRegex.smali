.class final Lorg/jsoup/helper/Re2jRegex;
.super Lorg/jsoup/helper/Regex;
.source "Re2jRegex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/helper/Re2jRegex$Re2jMatcher;
    }
.end annotation


# static fields
.field private static final unused:Ljava/util/regex/Pattern;


# instance fields
.field private final re2jPattern:Lcom/google/re2j/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 7
    const-string v0, ""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/jsoup/helper/Re2jRegex;->unused:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Lcom/google/re2j/Pattern;)V
    .locals 1
    .param p1, "re2jPattern"    # Lcom/google/re2j/Pattern;

    .line 12
    sget-object v0, Lorg/jsoup/helper/Re2jRegex;->unused:Ljava/util/regex/Pattern;

    invoke-direct {p0, v0}, Lorg/jsoup/helper/Regex;-><init>(Ljava/util/regex/Pattern;)V

    .line 13
    iput-object p1, p0, Lorg/jsoup/helper/Re2jRegex;->re2jPattern:Lcom/google/re2j/Pattern;

    .line 14
    return-void
.end method

.method public static compile(Ljava/lang/String;)Lorg/jsoup/helper/Regex;
    .locals 4
    .param p0, "regex"    # Ljava/lang/String;

    .line 18
    :try_start_0
    new-instance v0, Lorg/jsoup/helper/Re2jRegex;

    invoke-static {p0}, Lcom/google/re2j/Pattern;->compile(Ljava/lang/String;)Lcom/google/re2j/Pattern;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jsoup/helper/Re2jRegex;-><init>(Lcom/google/re2j/Pattern;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/StackOverflowError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 21
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 22
    .local v0, "e":Ljava/lang/VirtualMachineError;
    :goto_0
    new-instance v1, Lorg/jsoup/helper/ValidationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pattern complexity error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/VirtualMachineError;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jsoup/helper/ValidationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 19
    .end local v0    # "e":Ljava/lang/VirtualMachineError;
    :catch_2
    move-exception v0

    .line 20
    .local v0, "e":Ljava/lang/RuntimeException;
    new-instance v1, Lorg/jsoup/helper/ValidationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pattern syntax error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jsoup/helper/ValidationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public matcher(Ljava/lang/CharSequence;)Lorg/jsoup/helper/Regex$Matcher;
    .locals 2
    .param p1, "input"    # Ljava/lang/CharSequence;

    .line 28
    new-instance v0, Lorg/jsoup/helper/Re2jRegex$Re2jMatcher;

    iget-object v1, p0, Lorg/jsoup/helper/Re2jRegex;->re2jPattern:Lcom/google/re2j/Pattern;

    invoke-virtual {v1, p1}, Lcom/google/re2j/Pattern;->matcher(Ljava/lang/CharSequence;)Lcom/google/re2j/Matcher;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jsoup/helper/Re2jRegex$Re2jMatcher;-><init>(Lcom/google/re2j/Matcher;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/jsoup/helper/Re2jRegex;->re2jPattern:Lcom/google/re2j/Pattern;

    invoke-virtual {v0}, Lcom/google/re2j/Pattern;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
