.class public final Lorg/jsoup/select/Evaluator$MatchesWholeOwnText;
.super Lorg/jsoup/select/Evaluator;
.source "Evaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/select/Evaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MatchesWholeOwnText"
.end annotation


# instance fields
.field private final pattern:Lorg/jsoup/helper/Regex;


# direct methods
.method public constructor <init>(Ljava/util/regex/Pattern;)V
    .locals 1
    .param p1, "pattern"    # Ljava/util/regex/Pattern;

    .line 1029
    invoke-static {p1}, Lorg/jsoup/helper/Regex;->fromPattern(Ljava/util/regex/Pattern;)Lorg/jsoup/helper/Regex;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/jsoup/select/Evaluator$MatchesWholeOwnText;-><init>(Lorg/jsoup/helper/Regex;)V

    .line 1030
    return-void
.end method

.method public constructor <init>(Lorg/jsoup/helper/Regex;)V
    .locals 0
    .param p1, "pattern"    # Lorg/jsoup/helper/Regex;

    .line 1024
    invoke-direct {p0}, Lorg/jsoup/select/Evaluator;-><init>()V

    .line 1025
    iput-object p1, p0, Lorg/jsoup/select/Evaluator$MatchesWholeOwnText;->pattern:Lorg/jsoup/helper/Regex;

    .line 1026
    return-void
.end method


# virtual methods
.method protected cost()I
    .locals 1

    .line 1039
    const/4 v0, 0x7

    return v0
.end method

.method public matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Z
    .locals 2
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "element"    # Lorg/jsoup/nodes/Element;

    .line 1034
    iget-object v0, p0, Lorg/jsoup/select/Evaluator$MatchesWholeOwnText;->pattern:Lorg/jsoup/helper/Regex;

    invoke-virtual {p2}, Lorg/jsoup/nodes/Element;->wholeOwnText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jsoup/helper/Regex;->matcher(Ljava/lang/CharSequence;)Lorg/jsoup/helper/Regex$Matcher;

    move-result-object v0

    .line 1035
    .local v0, "m":Lorg/jsoup/helper/Regex$Matcher;
    invoke-interface {v0}, Lorg/jsoup/helper/Regex$Matcher;->find()Z

    move-result v1

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1044
    iget-object v0, p0, Lorg/jsoup/select/Evaluator$MatchesWholeOwnText;->pattern:Lorg/jsoup/helper/Regex;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, ":matchesWholeOwnText(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
