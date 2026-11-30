.class final Lorg/jsoup/nodes/Element$NodeList;
.super Ljava/util/ArrayList;
.source "Element.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jsoup/nodes/Element;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "NodeList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lorg/jsoup/nodes/Node;",
        ">;"
    }
.end annotation


# instance fields
.field validChildren:Z


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "size"    # I

    .line 2109
    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2106
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/nodes/Element$NodeList;->validChildren:Z

    .line 2110
    return-void
.end method


# virtual methods
.method incrementMod()V
    .locals 1

    .line 2118
    iget v0, p0, Lorg/jsoup/nodes/Element$NodeList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jsoup/nodes/Element$NodeList;->modCount:I

    .line 2119
    return-void
.end method

.method modCount()I
    .locals 1

    .line 2114
    iget v0, p0, Lorg/jsoup/nodes/Element$NodeList;->modCount:I

    return v0
.end method
