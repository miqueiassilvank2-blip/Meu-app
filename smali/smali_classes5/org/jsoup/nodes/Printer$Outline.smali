.class Lorg/jsoup/nodes/Printer$Outline;
.super Lorg/jsoup/nodes/Printer$Pretty;
.source "Printer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/nodes/Printer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Outline"
.end annotation


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V
    .locals 0
    .param p1, "root"    # Lorg/jsoup/nodes/Node;
    .param p2, "accum"    # Lorg/jsoup/internal/QuietAppendable;
    .param p3, "settings"    # Lorg/jsoup/nodes/Document$OutputSettings;

    .line 216
    invoke-direct {p0, p1, p2, p3}, Lorg/jsoup/nodes/Printer$Pretty;-><init>(Lorg/jsoup/nodes/Node;Lorg/jsoup/internal/QuietAppendable;Lorg/jsoup/nodes/Document$OutputSettings;)V

    .line 217
    return-void
.end method


# virtual methods
.method isBlockEl(Lorg/jsoup/nodes/Node;)Z
    .locals 1
    .param p1, "node"    # Lorg/jsoup/nodes/Node;

    .line 221
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method shouldIndent(Lorg/jsoup/nodes/Node;)Z
    .locals 3
    .param p1, "node"    # Lorg/jsoup/nodes/Node;

    .line 226
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object v1, p0, Lorg/jsoup/nodes/Printer$Outline;->root:Lorg/jsoup/nodes/Node;

    if-eq p1, v1, :cond_4

    iget-boolean v1, p0, Lorg/jsoup/nodes/Printer$Outline;->preserveWhitespace:Z

    if-nez v1, :cond_4

    invoke-static {p1}, Lorg/jsoup/nodes/Printer$Outline;->isBlankText(Lorg/jsoup/nodes/Node;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    instance-of v1, p1, Lorg/jsoup/nodes/TextNode;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 229
    invoke-virtual {p1}, Lorg/jsoup/nodes/Node;->previousSibling()Lorg/jsoup/nodes/Node;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lorg/jsoup/nodes/Node;->nextSibling()Lorg/jsoup/nodes/Node;

    move-result-object v1

    if-eqz v1, :cond_2

    :cond_1
    move v0, v2

    :cond_2
    return v0

    .line 231
    :cond_3
    return v2

    .line 227
    :cond_4
    :goto_0
    return v0
.end method
