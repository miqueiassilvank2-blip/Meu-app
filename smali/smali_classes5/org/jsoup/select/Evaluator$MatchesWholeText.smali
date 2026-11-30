.class public final Lorg/jsoup/select/Evaluator$MatchesWholeText;
.super Lorg/jsoup/select/Evaluator;
.source "Evaluator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/select/Evaluator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MatchesWholeText"
.end annotation


# instance fields
.field private final pattern:Lorg/jsoup/helper/Regex;


# direct methods
.method public constructor <init>(Ljava/util/regex/Pattern;)V
    .locals 1
    .param p1, "pattern"    # Ljava/util/regex/Pattern;

    .line 998
    invoke-direct {p0}, Lorg/jsoup/select/Evaluator;-><init>()V

    .line 999
    invoke-static {p1}, Lorg/jsoup/helper/Regex;->fromPattern(Ljava/util/regex/Pattern;)Lorg/jsoup/helper/Regex;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/select/Evaluator$MatchesWholeText;->pattern:Lorg/jsoup/helper/Regex;

    .line 1000
    return-void
.end method

.method public constructor <init>(Lorg/jsoup/helper/Regex;)V
    .locals 0
    .param p1, "pattern"    # Lorg/jsoup/helper/Regex;

    .line 994
    invoke-direct {p0}, Lorg/jsoup/select/Evaluator;-><init>()V

    .line 995
    iput-object p1, p0, Lorg/jsoup/select/Evaluator$MatchesWholeText;->pattern:Lorg/jsoup/helper/Regex;

    .line 996
    return-void
.end method


# virtual methods
.method protected cost()I
    .locals 1

    .line 1008
    const/16 v0, 0x8

    return v0
.end method

.method public matches(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Z
    .locals 2
    .param p1, "root"    # Lorg/jsoup/nodes/Element;
    .param p2, "element"    # Lorg/jsoup/nodes/Element;

    .line 1004
    iget-object v0, p0, Lorg/jsoup/select/Evaluator$MatchesWholeText;->pattern:Lorg/jsoup/helper/Regex;

    invoke-virtual {p2}, Lorg/jsoup/nodes/Element;->wholeText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jsoup/helper/Regex;->matcher(Ljava/lang/CharSequence;)Lorg/jsoup/helper/Regex$Matcher;

    move-result-object v0

    invoke-interface {v0}, Lorg/jsoup/helper/Regex$Matcher;->find()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1013
    iget-object v0, p0, Lorg/jsoup/select/Evaluator$MatchesWholeText;->pattern:Lorg/jsoup/helper/Regex;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, ":matchesWholeText(%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
