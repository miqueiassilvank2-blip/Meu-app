.class public Lorg/mozilla/javascript/Node;
.super Ljava/lang/Object;
.source "Node.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/Node$NodeIterator;,
        Lorg/mozilla/javascript/Node$PropListItem;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/mozilla/javascript/Node;",
        ">;"
    }
.end annotation


# static fields
.field public static final ARROW_FUNCTION_PROP:I = 0x1a

.field public static final ATTRIBUTE_FLAG:I = 0x2

.field public static final BOTH:I = 0x0

.field public static final CASEARRAY_PROP:I = 0x5

.field public static final CATCH_SCOPE_PROP:I = 0xe

.field public static final CONTROL_BLOCK_PROP:I = 0x12

.field public static final DECR_FLAG:I = 0x1

.field public static final DESCENDANTS_FLAG:I = 0x4

.field public static final DESTRUCTURING_ARRAY_LENGTH:I = 0x15

.field public static final DESTRUCTURING_NAMES:I = 0x16

.field public static final DESTRUCTURING_PARAMS:I = 0x17

.field public static final DIRECTCALL_PROP:I = 0x9

.field public static final END_DROPS_OFF:I = 0x1

.field public static final END_RETURNS:I = 0x2

.field public static final END_RETURNS_VALUE:I = 0x4

.field public static final END_UNREACHED:I = 0x0

.field public static final END_YIELDS:I = 0x8

.field public static final EXPRESSION_CLOSURE_PROP:I = 0x19

.field public static final FUNCTION_PROP:I = 0x1

.field public static final GENERATOR_END_PROP:I = 0x14

.field public static final INCRDECR_PROP:I = 0xd

.field public static final ISNUMBER_PROP:I = 0x8

.field public static final JSDOC_PROP:I = 0x18

.field public static final LABEL_ID_PROP:I = 0xf

.field public static final LAST_PROP:I = 0x1f

.field public static final LEFT:I = 0x1

.field public static final LOCAL_BLOCK_PROP:I = 0x3

.field public static final LOCAL_PROP:I = 0x2

.field public static final MEMBER_TYPE_PROP:I = 0x10

.field public static final NAME_PROP:I = 0x11

.field public static final NON_SPECIALCALL:I = 0x0

.field private static final NOT_SET:Lorg/mozilla/javascript/Node;

.field public static final OBJECT_IDS_PROP:I = 0xc

.field public static final OBJECT_LITERAL_DESTRUCTURING:I = 0x1d

.field public static final OPTIONAL_CHAINING:I = 0x1e

.field public static final PARENTHESIZED_PROP:I = 0x13

.field public static final POST_FLAG:I = 0x2

.field public static final PROPERTY_FLAG:I = 0x1

.field public static final REGEXP_PROP:I = 0x4

.field public static final RIGHT:I = 0x2

.field public static final SKIP_INDEXES_PROP:I = 0xb

.field public static final SPECIALCALL_EVAL:I = 0x1

.field public static final SPECIALCALL_PROP:I = 0xa

.field public static final SPECIALCALL_WITH:I = 0x2

.field public static final SUPER_PROPERTY_ACCESS:I = 0x1f

.field public static final TARGETBLOCK_PROP:I = 0x6

.field public static final TEMPLATE_LITERAL_PROP:I = 0x1b

.field public static final TRAILING_COMMA:I = 0x1c

.field public static final VARIABLE_PROP:I = 0x7


# instance fields
.field private column:I

.field protected first:Lorg/mozilla/javascript/Node;

.field protected last:Lorg/mozilla/javascript/Node;

.field protected lineno:I

.field protected next:Lorg/mozilla/javascript/Node;

.field protected propListHead:Lorg/mozilla/javascript/Node$PropListItem;

.field protected type:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetNOT_SET()Lorg/mozilla/javascript/Node;
    .locals 1

    sget-object v0, Lorg/mozilla/javascript/Node;->NOT_SET:Lorg/mozilla/javascript/Node;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 322
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    sput-object v0, Lorg/mozilla/javascript/Node;->NOT_SET:Lorg/mozilla/javascript/Node;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "nodeType"    # I

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 1273
    iput v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 1274
    iput v0, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 96
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 97
    return-void
.end method

.method public constructor <init>(III)V
    .locals 1
    .param p1, "nodeType"    # I
    .param p2, "line"    # I
    .param p3, "column"    # I

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 1273
    iput v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 1274
    iput v0, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 123
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 124
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 125
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "nodeType"    # I
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 1273
    iput v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 1274
    iput v0, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 100
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 101
    iput-object p2, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    iput-object p2, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 102
    const/4 v0, 0x0

    iput-object v0, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 103
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;II)V
    .locals 0
    .param p1, "nodeType"    # I
    .param p2, "child"    # Lorg/mozilla/javascript/Node;
    .param p3, "line"    # I
    .param p4, "column"    # I

    .line 128
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 129
    invoke-virtual {p0, p3, p4}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 130
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "nodeType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 1273
    iput v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 1274
    iput v0, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 106
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 107
    iput-object p2, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 108
    iput-object p3, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 109
    iput-object p3, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 110
    const/4 v0, 0x0

    iput-object v0, p3, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 111
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)V
    .locals 0
    .param p1, "nodeType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;
    .param p4, "line"    # I
    .param p5, "column"    # I

    .line 133
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 134
    invoke-virtual {p0, p4, p5}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 135
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "nodeType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "mid"    # Lorg/mozilla/javascript/Node;
    .param p4, "right"    # Lorg/mozilla/javascript/Node;

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1269
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 1273
    iput v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 1274
    iput v0, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 114
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 115
    iput-object p2, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 116
    iput-object p4, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 117
    iput-object p3, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 118
    iput-object p4, p3, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 119
    const/4 v0, 0x0

    iput-object v0, p4, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 120
    return-void
.end method

.method public constructor <init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)V
    .locals 0
    .param p1, "nodeType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "mid"    # Lorg/mozilla/javascript/Node;
    .param p4, "right"    # Lorg/mozilla/javascript/Node;
    .param p5, "line"    # I
    .param p6, "column"    # I

    .line 138
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 139
    invoke-virtual {p0, p5, p6}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 140
    return-void
.end method

.method private static appendPrintId(Lorg/mozilla/javascript/Node;Ljava/util/Map;Ljava/lang/StringBuilder;)V
    .locals 0
    .param p0, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 1258
    .local p1, "printIds":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/Node;Ljava/lang/Integer;>;"
    return-void
.end method

.method private endCheck()I
    .locals 2

    .line 865
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 915
    return v1

    .line 870
    :sswitch_0
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    return v0

    .line 871
    :cond_0
    return v1

    .line 890
    :sswitch_1
    invoke-direct {p0}, Lorg/mozilla/javascript/Node;->endCheckLoop()I

    move-result v0

    return v0

    .line 886
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    return v0

    .line 887
    :cond_1
    return v1

    .line 895
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_2

    return v1

    .line 897
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget v0, v0, Lorg/mozilla/javascript/Node;->type:I

    sparse-switch v0, :sswitch_data_1

    .line 911
    invoke-direct {p0}, Lorg/mozilla/javascript/Node;->endCheckBlock()I

    move-result v0

    return v0

    .line 899
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheckLabel()I

    move-result v0

    return v0

    .line 905
    :sswitch_5
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheckSwitch()I

    move-result v0

    return v0

    .line 908
    :sswitch_6
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheckTry()I

    move-result v0

    return v0

    .line 902
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->endCheckIf()I

    move-result v0

    return v0

    .line 867
    :sswitch_8
    invoke-direct {p0}, Lorg/mozilla/javascript/Node;->endCheckBreak()I

    move-result v0

    return v0

    .line 875
    :sswitch_9
    const/16 v0, 0x8

    return v0

    .line 879
    :sswitch_a
    const/4 v0, 0x0

    return v0

    .line 882
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    return v0

    .line 883
    :cond_3
    const/4 v0, 0x2

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_b
        0x37 -> :sswitch_a
        0x4e -> :sswitch_9
        0x85 -> :sswitch_8
        0x86 -> :sswitch_a
        0x8f -> :sswitch_3
        0x91 -> :sswitch_2
        0x92 -> :sswitch_1
        0x93 -> :sswitch_0
        0x9b -> :sswitch_3
        0xb3 -> :sswitch_9
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x7 -> :sswitch_7
        0x5a -> :sswitch_6
        0x7f -> :sswitch_5
        0x90 -> :sswitch_4
    .end sparse-switch
.end method

.method private endCheckBlock()I
    .locals 3

    .line 816
    const/4 v0, 0x1

    .line 820
    .local v0, "rv":I
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .local v1, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_0

    if-eqz v1, :cond_0

    .line 821
    and-int/lit8 v0, v0, -0x2

    .line 822
    invoke-direct {v1}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v2

    or-int/2addr v0, v2

    .line 820
    iget-object v1, v1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 824
    :cond_0
    return v0
.end method

.method private endCheckBreak()I
    .locals 3

    .line 850
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Jump;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getJumpStatement()Lorg/mozilla/javascript/ast/Jump;

    move-result-object v0

    .line 851
    .local v0, "n":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x12

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 852
    const/4 v1, 0x0

    return v1
.end method

.method private endCheckIf()I
    .locals 4

    .line 674
    const/4 v0, 0x0

    .line 676
    .local v0, "rv":I
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 677
    .local v1, "th":Lorg/mozilla/javascript/Node;
    move-object v2, p0

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    iget-object v2, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 679
    .local v2, "el":Lorg/mozilla/javascript/Node;
    invoke-direct {v1}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    .line 681
    if-eqz v2, :cond_0

    invoke-direct {v2}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v3

    or-int/2addr v0, v3

    goto :goto_0

    .line 682
    :cond_0
    or-int/lit8 v0, v0, 0x1

    .line 684
    :goto_0
    return v0
.end method

.method private endCheckLabel()I
    .locals 3

    .line 835
    const/4 v0, 0x0

    .line 837
    .local v0, "rv":I
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    invoke-direct {v1}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    .line 838
    const/16 v1, 0x12

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v1

    or-int/2addr v0, v1

    .line 840
    return v0
.end method

.method private endCheckLoop()I
    .locals 4

    .line 784
    const/4 v0, 0x0

    .line 791
    .local v0, "rv":I
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .local v1, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    iget-object v2, v1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iget-object v3, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-eq v2, v3, :cond_0

    iget-object v1, v1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 794
    :cond_0
    iget v2, v1, Lorg/mozilla/javascript/Node;->type:I

    const/4 v3, 0x6

    if-eq v2, v3, :cond_1

    const/4 v2, 0x1

    return v2

    .line 797
    :cond_1
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    iget-object v2, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    iget-object v2, v2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    invoke-direct {v2}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    .line 800
    iget-object v2, v1, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget v2, v2, Lorg/mozilla/javascript/Node;->type:I

    const/16 v3, 0x32

    if-ne v2, v3, :cond_2

    and-int/lit8 v0, v0, -0x2

    .line 803
    :cond_2
    const/16 v2, 0x12

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v2

    or-int/2addr v0, v2

    .line 805
    return v0
.end method

.method private endCheckSwitch()I
    .locals 1

    .line 695
    const/4 v0, 0x0

    .line 719
    .local v0, "rv":I
    return v0
.end method

.method private endCheckTry()I
    .locals 1

    .line 731
    const/4 v0, 0x0

    .line 764
    .local v0, "rv":I
    return v0
.end method

.method private ensureProperty(I)Lorg/mozilla/javascript/Node$PropListItem;
    .locals 3
    .param p1, "propType"    # I

    .line 461
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->lookupProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 462
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    if-nez v0, :cond_0

    .line 463
    new-instance v1, Lorg/mozilla/javascript/Node$PropListItem;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node$PropListItem;-><init>(Lorg/mozilla/javascript/Node-IA;)V

    move-object v0, v1

    .line 464
    iput p1, v0, Lorg/mozilla/javascript/Node$PropListItem;->type:I

    .line 465
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->propListHead:Lorg/mozilla/javascript/Node$PropListItem;

    iput-object v1, v0, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    .line 466
    iput-object v0, p0, Lorg/mozilla/javascript/Node;->propListHead:Lorg/mozilla/javascript/Node$PropListItem;

    .line 468
    :cond_0
    return-object v0
.end method

.method private static generatePrintIds(Lorg/mozilla/javascript/Node;Ljava/util/Map;)V
    .locals 0
    .param p0, "n"    # Lorg/mozilla/javascript/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1244
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/Node;Ljava/lang/Integer;>;"
    return-void
.end method

.method private lookupProperty(I)Lorg/mozilla/javascript/Node$PropListItem;
    .locals 2
    .param p1, "propType"    # I

    .line 453
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->propListHead:Lorg/mozilla/javascript/Node$PropListItem;

    .line 454
    .local v0, "x":Lorg/mozilla/javascript/Node$PropListItem;
    :goto_0
    if-eqz v0, :cond_0

    iget v1, v0, Lorg/mozilla/javascript/Node$PropListItem;->type:I

    if-eq p1, v1, :cond_0

    .line 455
    iget-object v0, v0, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    goto :goto_0

    .line 457
    :cond_0
    return-object v0
.end method

.method public static newNumber(D)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "number"    # D

    .line 143
    new-instance v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/NumberLiteral;-><init>()V

    .line 144
    .local v0, "n":Lorg/mozilla/javascript/ast/NumberLiteral;
    invoke-virtual {v0, p0, p1}, Lorg/mozilla/javascript/ast/NumberLiteral;->setNumber(D)V

    .line 145
    return-object v0
.end method

.method public static newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "type"    # I
    .param p1, "str"    # Ljava/lang/String;

    .line 153
    new-instance v0, Lorg/mozilla/javascript/ast/Name;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/Name;-><init>()V

    .line 154
    .local v0, "name":Lorg/mozilla/javascript/ast/Name;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Name;->setIdentifier(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/ast/Name;->setType(I)Lorg/mozilla/javascript/Node;

    .line 156
    return-object v0
.end method

.method public static newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "str"    # Ljava/lang/String;

    .line 149
    const/16 v0, 0x2e

    invoke-static {v0, p0}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method public static newTarget()Lorg/mozilla/javascript/Node;
    .locals 2

    .line 586
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x91

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    return-object v0
.end method

.method private static final propToString(I)Ljava/lang/String;
    .locals 1
    .param p0, "propType"    # I

    .line 449
    const/4 v0, 0x0

    return-object v0
.end method

.method private resetTargets_r()V
    .locals 2

    .line 1031
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x91

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x4e

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0xb3

    if-ne v0, v1, :cond_1

    .line 1032
    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Node;->labelId(I)V

    .line 1034
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 1035
    .local v0, "child":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v0, :cond_2

    .line 1036
    invoke-direct {v0}, Lorg/mozilla/javascript/Node;->resetTargets_r()V

    .line 1037
    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 1039
    :cond_2
    return-void
.end method

.method private toString(Ljava/util/Map;Ljava/lang/StringBuilder;)V
    .locals 0
    .param p2, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 1202
    .local p1, "printIds":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/Node;Ljava/lang/Integer;>;"
    return-void
.end method

.method private static toStringTreeHelper(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Ljava/util/Map;ILjava/lang/StringBuilder;)V
    .locals 0
    .param p0, "treeTop"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p3, "level"    # I
    .param p4, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ScriptNode;",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/Map<",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/lang/Integer;",
            ">;I",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 1235
    .local p2, "printIds":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/Node;Ljava/lang/Integer;>;"
    return-void
.end method


# virtual methods
.method public addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "newChild"    # Lorg/mozilla/javascript/Node;
    .param p2, "node"    # Lorg/mozilla/javascript/Node;

    .line 282
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_1

    .line 284
    iget-object v0, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iput-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 285
    iput-object p1, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 286
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-ne v0, p2, :cond_0

    iput-object p1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 287
    :cond_0
    return-void

    .line 283
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "newChild had siblings in addChildAfter"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addChildBefore(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "newChild"    # Lorg/mozilla/javascript/Node;
    .param p2, "node"    # Lorg/mozilla/javascript/Node;

    .line 269
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_1

    .line 271
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-ne v0, p2, :cond_0

    .line 272
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iput-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 273
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 274
    return-void

    .line 276
    :cond_0
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Node;->getChildBefore(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 277
    .local v0, "prev":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, p1, v0}, Lorg/mozilla/javascript/Node;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 278
    return-void

    .line 270
    .end local v0    # "prev":Lorg/mozilla/javascript/Node;
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "newChild had siblings in addChildBefore"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public addChildToBack(Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 239
    const/4 v0, 0x0

    iput-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 240
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_0

    .line 241
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    iput-object p1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 242
    return-void

    .line 244
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    iput-object p1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 245
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 246
    return-void
.end method

.method public addChildToFront(Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 231
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iput-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 232
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 233
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_0

    .line 234
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 236
    :cond_0
    return-void
.end method

.method public addChildrenToBack(Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "children"    # Lorg/mozilla/javascript/Node;

    .line 258
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    iput-object p1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 261
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastSibling()Lorg/mozilla/javascript/Node;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 262
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_1

    .line 263
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 265
    :cond_1
    return-void
.end method

.method public addChildrenToFront(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "children"    # Lorg/mozilla/javascript/Node;

    .line 249
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastSibling()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 250
    .local v0, "lastSib":Lorg/mozilla/javascript/Node;
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iput-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 251
    iput-object p1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 252
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-nez v1, :cond_0

    .line 253
    iput-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 255
    :cond_0
    return-void
.end method

.method public getBigInt()Ljava/math/BigInteger;
    .locals 2

    .line 553
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Can only be called when Token.BIGINT"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getChildBefore(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 213
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 214
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 215
    .local v0, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    iget-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-eq v1, p1, :cond_2

    .line 216
    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 217
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "node is not a child"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 219
    :cond_2
    return-object v0
.end method

.method public getColumn()I
    .locals 1

    .line 1266
    iget v0, p0, Lorg/mozilla/javascript/Node;->column:I

    return v0
.end method

.method public final getDouble()D
    .locals 2

    .line 544
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/NumberLiteral;->getNumber()D

    move-result-wide v0

    return-wide v0
.end method

.method public getExistingIntProp(I)I
    .locals 2
    .param p1, "propType"    # I

    .line 507
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->lookupProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 508
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    if-nez v0, :cond_0

    .line 509
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 511
    :cond_0
    iget v1, v0, Lorg/mozilla/javascript/Node$PropListItem;->intValue:I

    return v1
.end method

.method public getFirstChild()Lorg/mozilla/javascript/Node;
    .locals 1

    .line 201
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    return-object v0
.end method

.method public getIntProp(II)I
    .locals 2
    .param p1, "propType"    # I
    .param p2, "defaultValue"    # I

    .line 499
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->lookupProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 500
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    if-nez v0, :cond_0

    .line 501
    return p2

    .line 503
    :cond_0
    iget v1, v0, Lorg/mozilla/javascript/Node$PropListItem;->intValue:I

    return v1
.end method

.method public getJsDoc()Ljava/lang/String;
    .locals 2

    .line 175
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getJsDocNode()Lorg/mozilla/javascript/ast/Comment;

    move-result-object v0

    .line 176
    .local v0, "comment":Lorg/mozilla/javascript/ast/Comment;
    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Comment;->getValue()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 179
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getJsDocNode()Lorg/mozilla/javascript/ast/Comment;
    .locals 1

    .line 188
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Comment;

    return-object v0
.end method

.method public getLastChild()Lorg/mozilla/javascript/Node;
    .locals 1

    .line 205
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    return-object v0
.end method

.method public getLastSibling()Lorg/mozilla/javascript/Node;
    .locals 2

    .line 223
    move-object v0, p0

    .line 224
    .local v0, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    iget-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-eqz v1, :cond_0

    .line 225
    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 227
    :cond_0
    return-object v0
.end method

.method public getLineno()I
    .locals 1

    .line 534
    iget v0, p0, Lorg/mozilla/javascript/Node;->lineno:I

    return v0
.end method

.method public getNext()Lorg/mozilla/javascript/Node;
    .locals 1

    .line 209
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    return-object v0
.end method

.method public getProp(I)Ljava/lang/Object;
    .locals 2
    .param p1, "propType"    # I

    .line 491
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->lookupProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 492
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    if-nez v0, :cond_0

    .line 493
    const/4 v1, 0x0

    return-object v1

    .line 495
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/Node$PropListItem;->objectValue:Ljava/lang/Object;

    return-object v1
.end method

.method public getScope()Lorg/mozilla/javascript/ast/Scope;
    .locals 1

    .line 573
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    return-object v0
.end method

.method public final getString()Ljava/lang/String;
    .locals 1

    .line 562
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 160
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    return v0
.end method

.method public hasChildren()Z
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasConsistentReturnUsage()Z
    .locals 2

    .line 661
    invoke-direct {p0}, Lorg/mozilla/javascript/Node;->endCheck()I

    move-result v0

    .line 662
    .local v0, "n":I
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_1

    and-int/lit8 v1, v0, 0xb

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method public hasSideEffects()Z
    .locals 3

    .line 920
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 1007
    return v1

    .line 932
    :sswitch_0
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 933
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasSideEffects()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasSideEffects()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    move v1, v2

    :cond_3
    return v1

    .line 927
    :sswitch_1
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-nez v0, :cond_5

    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 928
    :cond_5
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasSideEffects()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iget-object v0, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasSideEffects()Z

    move-result v0

    if-eqz v0, :cond_6

    move v1, v2

    :cond_6
    return v1

    .line 923
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasSideEffects()Z

    move-result v0

    return v0

    .line 924
    :cond_7
    return v2

    .line 1004
    :sswitch_3
    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_3
        0x2 -> :sswitch_3
        0x3 -> :sswitch_3
        0x4 -> :sswitch_3
        0x5 -> :sswitch_3
        0x6 -> :sswitch_3
        0x7 -> :sswitch_3
        0x8 -> :sswitch_3
        0x1e -> :sswitch_3
        0x1f -> :sswitch_3
        0x25 -> :sswitch_3
        0x29 -> :sswitch_3
        0x2b -> :sswitch_3
        0x37 -> :sswitch_3
        0x38 -> :sswitch_3
        0x3d -> :sswitch_3
        0x3e -> :sswitch_3
        0x46 -> :sswitch_3
        0x4a -> :sswitch_3
        0x4b -> :sswitch_3
        0x4c -> :sswitch_3
        0x4e -> :sswitch_3
        0x5a -> :sswitch_3
        0x5b -> :sswitch_3
        0x62 -> :sswitch_2
        0x63 -> :sswitch_3
        0x64 -> :sswitch_3
        0x65 -> :sswitch_3
        0x66 -> :sswitch_3
        0x67 -> :sswitch_3
        0x68 -> :sswitch_3
        0x69 -> :sswitch_3
        0x6a -> :sswitch_3
        0x6b -> :sswitch_3
        0x6c -> :sswitch_3
        0x6d -> :sswitch_3
        0x6e -> :sswitch_3
        0x6f -> :sswitch_3
        0x70 -> :sswitch_3
        0x71 -> :sswitch_3
        0x72 -> :sswitch_3
        0x73 -> :sswitch_1
        0x75 -> :sswitch_0
        0x76 -> :sswitch_0
        0x77 -> :sswitch_3
        0x78 -> :sswitch_3
        0x7d -> :sswitch_3
        0x7e -> :sswitch_3
        0x7f -> :sswitch_3
        0x82 -> :sswitch_3
        0x83 -> :sswitch_3
        0x84 -> :sswitch_3
        0x85 -> :sswitch_3
        0x86 -> :sswitch_3
        0x87 -> :sswitch_3
        0x88 -> :sswitch_3
        0x89 -> :sswitch_3
        0x8a -> :sswitch_3
        0x8f -> :sswitch_3
        0x90 -> :sswitch_3
        0x91 -> :sswitch_3
        0x92 -> :sswitch_3
        0x93 -> :sswitch_2
        0x94 -> :sswitch_3
        0x95 -> :sswitch_3
        0x99 -> :sswitch_3
        0x9a -> :sswitch_3
        0x9b -> :sswitch_3
        0x9c -> :sswitch_3
        0xa7 -> :sswitch_3
        0xa8 -> :sswitch_3
        0xac -> :sswitch_3
        0xad -> :sswitch_3
        0xb3 -> :sswitch_3
    .end sparse-switch
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/javascript/Node;",
            ">;"
        }
    .end annotation

    .line 378
    new-instance v0, Lorg/mozilla/javascript/Node$NodeIterator;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/Node$NodeIterator;-><init>(Lorg/mozilla/javascript/Node;)V

    return-object v0
.end method

.method public final labelId()I
    .locals 2

    .line 590
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x91

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x4e

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0xb3

    if-eq v0, v1, :cond_0

    .line 591
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 593
    :cond_0
    const/16 v0, 0xf

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v0

    return v0
.end method

.method public labelId(I)V
    .locals 2
    .param p1, "labelId"    # I

    .line 597
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x91

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x4e

    if-eq v0, v1, :cond_0

    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0xb3

    if-eq v0, v1, :cond_0

    .line 598
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 600
    :cond_0
    const/16 v0, 0xf

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 601
    return-void
.end method

.method public putIntProp(II)V
    .locals 1
    .param p1, "propType"    # I
    .param p2, "prop"    # I

    .line 524
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->ensureProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 525
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    iput p2, v0, Lorg/mozilla/javascript/Node$PropListItem;->intValue:I

    .line 526
    return-void
.end method

.method public putProp(ILjava/lang/Object;)V
    .locals 1
    .param p1, "propType"    # I
    .param p2, "prop"    # Ljava/lang/Object;

    .line 515
    if-nez p2, :cond_0

    .line 516
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Node;->removeProp(I)V

    goto :goto_0

    .line 518
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Node;->ensureProperty(I)Lorg/mozilla/javascript/Node$PropListItem;

    move-result-object v0

    .line 519
    .local v0, "item":Lorg/mozilla/javascript/Node$PropListItem;
    iput-object p2, v0, Lorg/mozilla/javascript/Node$PropListItem;->objectValue:Ljava/lang/Object;

    .line 521
    .end local v0    # "item":Lorg/mozilla/javascript/Node$PropListItem;
    :goto_0
    return-void
.end method

.method public removeChild(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 290
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Node;->getChildBefore(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 291
    .local v0, "prev":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    iget-object v1, v1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iput-object v1, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 292
    :cond_0
    iget-object v1, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iput-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 293
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-ne p1, v1, :cond_1

    iput-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 294
    :cond_1
    const/4 v1, 0x0

    iput-object v1, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 295
    return-void
.end method

.method public removeChildren()V
    .locals 1

    .line 319
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    iput-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    .line 320
    return-void
.end method

.method public removeProp(I)V
    .locals 3
    .param p1, "propType"    # I

    .line 472
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->propListHead:Lorg/mozilla/javascript/Node$PropListItem;

    .line 473
    .local v0, "x":Lorg/mozilla/javascript/Node$PropListItem;
    if-eqz v0, :cond_3

    .line 474
    const/4 v1, 0x0

    .line 475
    .local v1, "prev":Lorg/mozilla/javascript/Node$PropListItem;
    :cond_0
    iget v2, v0, Lorg/mozilla/javascript/Node$PropListItem;->type:I

    if-eq v2, p1, :cond_1

    .line 476
    move-object v1, v0

    .line 477
    iget-object v0, v0, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    .line 478
    if-nez v0, :cond_0

    .line 479
    return-void

    .line 482
    :cond_1
    if-nez v1, :cond_2

    .line 483
    iget-object v2, v0, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    iput-object v2, p0, Lorg/mozilla/javascript/Node;->propListHead:Lorg/mozilla/javascript/Node$PropListItem;

    goto :goto_0

    .line 485
    :cond_2
    iget-object v2, v0, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    iput-object v2, v1, Lorg/mozilla/javascript/Node$PropListItem;->next:Lorg/mozilla/javascript/Node$PropListItem;

    .line 488
    .end local v1    # "prev":Lorg/mozilla/javascript/Node$PropListItem;
    :cond_3
    :goto_0
    return-void
.end method

.method public replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "child"    # Lorg/mozilla/javascript/Node;
    .param p2, "newChild"    # Lorg/mozilla/javascript/Node;

    .line 298
    if-ne p1, p2, :cond_0

    return-void

    .line 299
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iput-object v0, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 300
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    if-ne p1, v0, :cond_1

    .line 301
    iput-object p2, p0, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    goto :goto_0

    .line 303
    :cond_1
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/Node;->getChildBefore(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 304
    .local v0, "prev":Lorg/mozilla/javascript/Node;
    iput-object p2, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 306
    .end local v0    # "prev":Lorg/mozilla/javascript/Node;
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-ne p1, v0, :cond_2

    iput-object p2, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 307
    :cond_2
    const/4 v0, 0x0

    iput-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 308
    return-void
.end method

.method public replaceChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "prevChild"    # Lorg/mozilla/javascript/Node;
    .param p2, "newChild"    # Lorg/mozilla/javascript/Node;

    .line 311
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 312
    .local v0, "child":Lorg/mozilla/javascript/Node;
    iget-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    iput-object v1, p2, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 313
    iput-object p2, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 314
    iget-object v1, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    if-ne v0, v1, :cond_0

    iput-object p2, p0, Lorg/mozilla/javascript/Node;->last:Lorg/mozilla/javascript/Node;

    .line 315
    :cond_0
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    .line 316
    return-void
.end method

.method public resetTargets()V
    .locals 2

    .line 1023
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0x8a

    if-ne v0, v1, :cond_0

    .line 1024
    invoke-direct {p0}, Lorg/mozilla/javascript/Node;->resetTargets_r()V

    goto :goto_0

    .line 1026
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1028
    :goto_0
    return-void
.end method

.method public setBigInt(Ljava/math/BigInteger;)V
    .locals 2
    .param p1, "bigInt"    # Ljava/math/BigInteger;

    .line 557
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Can only be called when Token.BIGINT"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setDouble(D)V
    .locals 1
    .param p1, "number"    # D

    .line 548
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/ast/NumberLiteral;->setNumber(D)V

    .line 549
    return-void
.end method

.method public setJsDocNode(Lorg/mozilla/javascript/ast/Comment;)V
    .locals 1
    .param p1, "jsdocNode"    # Lorg/mozilla/javascript/ast/Comment;

    .line 193
    const/16 v0, 0x18

    invoke-virtual {p0, v0, p1}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 194
    return-void
.end method

.method public setLineColumnNumber(II)V
    .locals 0
    .param p1, "lineno"    # I
    .param p2, "column"    # I

    .line 538
    iput p1, p0, Lorg/mozilla/javascript/Node;->lineno:I

    .line 539
    iput p2, p0, Lorg/mozilla/javascript/Node;->column:I

    .line 540
    return-void
.end method

.method public setScope(Lorg/mozilla/javascript/ast/Scope;)V
    .locals 1
    .param p1, "s"    # Lorg/mozilla/javascript/ast/Scope;

    .line 578
    if-nez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 579
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_1

    .line 582
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Name;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 583
    return-void

    .line 580
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public final setString(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 567
    if-nez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 568
    :cond_0
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Name;->setIdentifier(Ljava/lang/String;)V

    .line 569
    return-void
.end method

.method public setType(I)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "type"    # I

    .line 165
    iput p1, p0, Lorg/mozilla/javascript/Node;->type:I

    .line 166
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 1048
    iget v0, p0, Lorg/mozilla/javascript/Node;->type:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringTree(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 1
    .param p1, "treeTop"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1210
    const/4 v0, 0x0

    return-object v0
.end method
