.class public Lorg/mozilla/javascript/EmbeddedSlotMap;
.super Ljava/lang/Object;
.source "EmbeddedSlotMap.java"

# interfaces
.implements Lorg/mozilla/javascript/SlotMap;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;
    }
.end annotation


# static fields
.field private static final INITIAL_SLOT_SIZE:I = 0x4


# instance fields
.field private count:I

.field private firstAdded:Lorg/mozilla/javascript/Slot;

.field private lastAdded:Lorg/mozilla/javascript/Slot;

.field private slots:[Lorg/mozilla/javascript/Slot;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V
    .locals 2
    .param p0, "addSlots"    # [Lorg/mozilla/javascript/Slot;
    .param p1, "slot"    # Lorg/mozilla/javascript/Slot;

    .line 258
    array-length v0, p0

    iget v1, p1, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v0

    .line 259
    .local v0, "insertPos":I
    aget-object v1, p0, v0

    iput-object v1, p1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 260
    aput-object p1, p0, v0

    .line 261
    return-void
.end method

.method private static copyTable([Lorg/mozilla/javascript/Slot;[Lorg/mozilla/javascript/Slot;)V
    .locals 4
    .param p0, "oldSlots"    # [Lorg/mozilla/javascript/Slot;
    .param p1, "newSlots"    # [Lorg/mozilla/javascript/Slot;

    .line 244
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 245
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v2, :cond_0

    .line 246
    iget-object v3, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 247
    .local v3, "nextSlot":Lorg/mozilla/javascript/Slot;
    invoke-static {p1, v2}, Lorg/mozilla/javascript/EmbeddedSlotMap;->addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 248
    move-object v2, v3

    .line 249
    .end local v3    # "nextSlot":Lorg/mozilla/javascript/Slot;
    goto :goto_1

    .line 244
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 251
    :cond_1
    return-void
.end method

.method private createNewSlot(Lorg/mozilla/javascript/Slot;)V
    .locals 2
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 120
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    const/4 v1, 0x4

    if-nez v0, :cond_0

    .line 122
    new-array v0, v1, [Lorg/mozilla/javascript/Slot;

    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 126
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v0, v0, 0x1

    mul-int/2addr v0, v1

    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x3

    if-le v0, v1, :cond_1

    .line 128
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Lorg/mozilla/javascript/Slot;

    .line 129
    .local v0, "newSlots":[Lorg/mozilla/javascript/Slot;
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->copyTable([Lorg/mozilla/javascript/Slot;[Lorg/mozilla/javascript/Slot;)V

    .line 130
    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 133
    .end local v0    # "newSlots":[Lorg/mozilla/javascript/Slot;
    :cond_1
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->insertNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 134
    return-void
.end method

.method private static getSlotIndex(II)I
    .locals 1
    .param p0, "tableSize"    # I
    .param p1, "indexOrHash"    # I

    .line 267
    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p1

    return v0
.end method

.method private insertNewSlot(Lorg/mozilla/javascript/Slot;)V
    .locals 1
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 202
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    .line 204
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-eqz v0, :cond_0

    .line 205
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    iput-object p1, v0, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 207
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-nez v0, :cond_1

    .line 208
    iput-object p1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 210
    :cond_1
    iput-object p1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 211
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    invoke-static {v0, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->addKnownAbsentSlot([Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;)V

    .line 212
    return-void
.end method

.method private removeSlot(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;ILjava/lang/Object;)V
    .locals 2
    .param p1, "slot"    # Lorg/mozilla/javascript/Slot;
    .param p2, "prev"    # Lorg/mozilla/javascript/Slot;
    .param p3, "ix"    # I
    .param p4, "key"    # Ljava/lang/Object;

    .line 215
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    .line 217
    if-ne p2, p1, :cond_0

    .line 218
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    iget-object v1, p1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    aput-object v1, v0, p3

    goto :goto_0

    .line 220
    :cond_0
    iget-object v0, p1, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    iput-object v0, p2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 228
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-ne p1, v0, :cond_1

    .line 229
    const/4 p2, 0x0

    .line 230
    iget-object v0, p1, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    goto :goto_2

    .line 232
    :cond_1
    iget-object p2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 233
    :goto_1
    iget-object v0, p2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    if-eq v0, p1, :cond_2

    .line 234
    iget-object p2, p2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 236
    :cond_2
    iget-object v0, p1, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v0, p2, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 238
    :goto_2
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-ne p1, v0, :cond_3

    .line 239
    iput-object p2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 241
    :cond_3
    return-void
.end method


# virtual methods
.method public add(Lorg/mozilla/javascript/Slot;)V
    .locals 1
    .param p1, "newSlot"    # Lorg/mozilla/javascript/Slot;

    .line 195
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    if-nez v0, :cond_0

    .line 196
    const/4 v0, 0x4

    new-array v0, v0, [Lorg/mozilla/javascript/Slot;

    iput-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    .line 198
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->insertNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 199
    return-void
.end method

.method public compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;
    .locals 7
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Lorg/mozilla/javascript/Slot;",
            ">(",
            "Ljava/lang/Object;",
            "I",
            "Lorg/mozilla/javascript/SlotMap$SlotComputer<",
            "TS;>;)TS;"
        }
    .end annotation

    .line 138
    .local p3, "c":Lorg/mozilla/javascript/SlotMap$SlotComputer;, "Lorg/mozilla/javascript/SlotMap$SlotComputer<TS;>;"
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 140
    .local v0, "indexOrHash":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    if-eqz v1, :cond_9

    .line 142
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v1

    .line 143
    .local v1, "slotIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v2, v2, v1

    .line 144
    .local v2, "prev":Lorg/mozilla/javascript/Slot;
    move-object v3, v2

    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v3, :cond_2

    .line 145
    iget v4, v3, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v0, v4, :cond_1

    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 146
    goto :goto_2

    .line 148
    :cond_1
    move-object v2, v3

    .line 144
    iget-object v3, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 150
    :cond_2
    :goto_2
    if-eqz v3, :cond_9

    .line 152
    invoke-interface {p3, p1, p2, v3}, Lorg/mozilla/javascript/SlotMap$SlotComputer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;

    move-result-object v4

    .line 153
    .local v4, "newSlot":Lorg/mozilla/javascript/Slot;, "TS;"
    if-nez v4, :cond_3

    .line 155
    invoke-direct {p0, v3, v2, v1, p1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->removeSlot(Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/Slot;ILjava/lang/Object;)V

    goto :goto_6

    .line 156
    :cond_3
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 158
    if-ne v2, v3, :cond_4

    .line 159
    iget-object v5, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aput-object v4, v5, v1

    goto :goto_3

    .line 161
    :cond_4
    iput-object v4, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 163
    :goto_3
    iget-object v5, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    iput-object v5, v4, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    .line 165
    iget-object v5, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    if-ne v3, v5, :cond_5

    .line 166
    iput-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    goto :goto_5

    .line 168
    :cond_5
    iget-object v5, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    .line 169
    .local v5, "ps":Lorg/mozilla/javascript/Slot;
    :goto_4
    if-eqz v5, :cond_6

    iget-object v6, v5, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    if-eq v6, v3, :cond_6

    .line 170
    iget-object v5, v5, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    goto :goto_4

    .line 172
    :cond_6
    if-eqz v5, :cond_7

    .line 173
    iput-object v4, v5, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 176
    .end local v5    # "ps":Lorg/mozilla/javascript/Slot;
    :cond_7
    :goto_5
    iget-object v5, v3, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    iput-object v5, v4, Lorg/mozilla/javascript/Slot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 177
    iget-object v5, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    if-ne v3, v5, :cond_8

    .line 178
    iput-object v4, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->lastAdded:Lorg/mozilla/javascript/Slot;

    .line 181
    :cond_8
    :goto_6
    return-object v4

    .line 186
    .end local v1    # "slotIndex":I
    .end local v2    # "prev":Lorg/mozilla/javascript/Slot;
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v4    # "newSlot":Lorg/mozilla/javascript/Slot;, "TS;"
    :cond_9
    const/4 v1, 0x0

    invoke-interface {p3, p1, p2, v1}, Lorg/mozilla/javascript/SlotMap$SlotComputer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    .line 187
    .local v1, "newSlot":Lorg/mozilla/javascript/Slot;, "TS;"
    if-eqz v1, :cond_a

    .line 188
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->createNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 190
    :cond_a
    return-object v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 65
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/javascript/Slot;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;

    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->firstAdded:Lorg/mozilla/javascript/Slot;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap$Iter;-><init>(Lorg/mozilla/javascript/Slot;)V

    return-object v0
.end method

.method public modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "attributes"    # I

    .line 98
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 101
    .local v0, "indexOrHash":I
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    if-eqz v1, :cond_3

    .line 102
    iget-object v1, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v1, v1

    invoke-static {v1, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v1

    .line 103
    .local v1, "slotIndex":I
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v2, v2, v1

    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v2, :cond_2

    .line 104
    iget v3, v2, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v0, v3, :cond_1

    iget-object v3, v2, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v3, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 105
    goto :goto_2

    .line 103
    :cond_1
    iget-object v2, v2, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 108
    :cond_2
    :goto_2
    if-eqz v2, :cond_3

    .line 109
    return-object v2

    .line 114
    .end local v1    # "slotIndex":I
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_3
    new-instance v1, Lorg/mozilla/javascript/Slot;

    invoke-direct {v1, p1, p2, p3}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    .line 115
    .local v1, "newSlot":Lorg/mozilla/javascript/Slot;
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/EmbeddedSlotMap;->createNewSlot(Lorg/mozilla/javascript/Slot;)V

    .line 116
    return-object v1
.end method

.method public query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;
    .locals 5
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 76
    iget-object v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 77
    return-object v1

    .line 80
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, p2

    .line 81
    .local v0, "indexOrHash":I
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    array-length v2, v2

    invoke-static {v2, v0}, Lorg/mozilla/javascript/EmbeddedSlotMap;->getSlotIndex(II)I

    move-result v2

    .line 82
    .local v2, "slotIndex":I
    iget-object v3, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->slots:[Lorg/mozilla/javascript/Slot;

    aget-object v3, v3, v2

    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    :goto_1
    if-eqz v3, :cond_3

    .line 83
    iget v4, v3, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    if-ne v0, v4, :cond_2

    iget-object v4, v3, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v4, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 84
    return-object v3

    .line 82
    :cond_2
    iget-object v3, v3, Lorg/mozilla/javascript/Slot;->next:Lorg/mozilla/javascript/Slot;

    goto :goto_1

    .line 87
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_3
    return-object v1
.end method

.method public size()I
    .locals 1

    .line 60
    iget v0, p0, Lorg/mozilla/javascript/EmbeddedSlotMap;->count:I

    return v0
.end method
