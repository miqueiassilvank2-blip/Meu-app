.class abstract Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;
.super Lcom/fasterxml/jackson/databind/deser/std/StdDeserializer;
.source "JsonNodeDeserializer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/fasterxml/jackson/databind/JsonNode;",
        ">",
        "Lcom/fasterxml/jackson/databind/deser/std/StdDeserializer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field protected final _supportsUpdates:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Boolean;)V
    .locals 0
    .param p2, "supportsUpdates"    # Ljava/lang/Boolean;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    .line 174
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    .local p1, "vc":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/databind/deser/std/StdDeserializer;-><init>(Ljava/lang/Class;)V

    .line 175
    iput-object p2, p0, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_supportsUpdates:Ljava/lang/Boolean;

    .line 176
    return-void
.end method


# virtual methods
.method protected final _fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 3
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 605
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getEmbeddedObject()Ljava/lang/Object;

    move-result-object v0

    .line 606
    .local v0, "ob":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 607
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v1

    return-object v1

    .line 609
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 610
    .local v1, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v2, [B

    if-ne v1, v2, :cond_1

    .line 611
    move-object v2, v0

    check-cast v2, [B

    check-cast v2, [B

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->binaryNode([B)Lcom/fasterxml/jackson/databind/node/BinaryNode;

    move-result-object v2

    return-object v2

    .line 614
    :cond_1
    instance-of v2, v0, Lcom/fasterxml/jackson/databind/util/RawValue;

    if-eqz v2, :cond_2

    .line 615
    move-object v2, v0

    check-cast v2, Lcom/fasterxml/jackson/databind/util/RawValue;

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->rawValueNode(Lcom/fasterxml/jackson/databind/util/RawValue;)Lcom/fasterxml/jackson/databind/node/ValueNode;

    move-result-object v2

    return-object v2

    .line 617
    :cond_2
    instance-of v2, v0, Lcom/fasterxml/jackson/databind/JsonNode;

    if-eqz v2, :cond_3

    .line 619
    move-object v2, v0

    check-cast v2, Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v2

    .line 622
    :cond_3
    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->pojoNode(Ljava/lang/Object;)Lcom/fasterxml/jackson/databind/node/ValueNode;

    move-result-object v2

    return-object v2
.end method

.method protected final _fromFloat(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 3
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 584
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getNumberType()Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    move-result-object v0

    .line 585
    .local v0, "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    sget-object v1, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->BIG_DECIMAL:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    if-ne v0, v1, :cond_0

    .line 586
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getDecimalValue()Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(Ljava/math/BigDecimal;)Lcom/fasterxml/jackson/databind/node/ValueNode;

    move-result-object v1

    return-object v1

    .line 588
    :cond_0
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->USE_BIG_DECIMAL_FOR_FLOATS:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {p2, v1}, Lcom/fasterxml/jackson/databind/DeserializationContext;->isEnabled(Lcom/fasterxml/jackson/databind/DeserializationFeature;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 591
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->isNaN()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 592
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getDoubleValue()D

    move-result-wide v1

    invoke-virtual {p3, v1, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(D)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v1

    return-object v1

    .line 594
    :cond_1
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getDecimalValue()Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {p3, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(Ljava/math/BigDecimal;)Lcom/fasterxml/jackson/databind/node/ValueNode;

    move-result-object v1

    return-object v1

    .line 596
    :cond_2
    sget-object v1, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->FLOAT:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    if-ne v0, v1, :cond_3

    .line 597
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getFloatValue()F

    move-result v1

    invoke-virtual {p3, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(F)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v1

    return-object v1

    .line 599
    :cond_3
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getDoubleValue()D

    move-result-wide v1

    invoke-virtual {p3, v1, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(D)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v1

    return-object v1
.end method

.method protected final _fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 4
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 560
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p2}, Lcom/fasterxml/jackson/databind/DeserializationContext;->getDeserializationFeatures()I

    move-result v0

    .line 561
    .local v0, "feats":I
    sget v1, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->F_MASK_INT_COERCIONS:I

    and-int/2addr v1, v0

    if-eqz v1, :cond_2

    .line 562
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->USE_BIG_INTEGER_FOR_INTS:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v1, v0}, Lcom/fasterxml/jackson/databind/DeserializationFeature;->enabledIn(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 563
    sget-object v1, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->BIG_INTEGER:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    .local v1, "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    goto :goto_0

    .line 564
    .end local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    :cond_0
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->USE_LONG_FOR_INTS:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v1, v0}, Lcom/fasterxml/jackson/databind/DeserializationFeature;->enabledIn(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 565
    sget-object v1, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->LONG:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    .restart local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    goto :goto_0

    .line 567
    .end local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    :cond_1
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getNumberType()Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    move-result-object v1

    .restart local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    goto :goto_0

    .line 570
    .end local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    :cond_2
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getNumberType()Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    move-result-object v1

    .line 572
    .restart local v1    # "nt":Lcom/fasterxml/jackson/core/JsonParser$NumberType;
    :goto_0
    sget-object v2, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->INT:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    if-ne v1, v2, :cond_3

    .line 573
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getIntValue()I

    move-result v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(I)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v2

    return-object v2

    .line 575
    :cond_3
    sget-object v2, Lcom/fasterxml/jackson/core/JsonParser$NumberType;->LONG:Lcom/fasterxml/jackson/core/JsonParser$NumberType;

    if-ne v1, v2, :cond_4

    .line 576
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getLongValue()J

    move-result-wide v2

    invoke-virtual {p3, v2, v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(J)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object v2

    return-object v2

    .line 578
    :cond_4
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getBigIntegerValue()Ljava/math/BigInteger;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(Ljava/math/BigInteger;)Lcom/fasterxml/jackson/databind/node/ValueNode;

    move-result-object v2

    return-object v2
.end method

.method protected _handleDuplicateField(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;Ljava/lang/String;Lcom/fasterxml/jackson/databind/node/ObjectNode;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)V
    .locals 3
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .param p4, "fieldName"    # Ljava/lang/String;
    .param p5, "objectNode"    # Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .param p6, "oldValue"    # Lcom/fasterxml/jackson/databind/JsonNode;
    .param p7, "newValue"    # Lcom/fasterxml/jackson/databind/JsonNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/fasterxml/jackson/core/JsonProcessingException;
        }
    .end annotation

    .line 225
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    sget-object v0, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_READING_DUP_TREE_KEY:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {p2, v0}, Lcom/fasterxml/jackson/databind/DeserializationContext;->isEnabled(Lcom/fasterxml/jackson/databind/DeserializationFeature;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    const-class v0, Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v1, "Duplicate field \'%s\' for `ObjectNode`: not allowed when `DeserializationFeature.FAIL_ON_READING_DUP_TREE_KEY` enabled"

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p2, v0, v1, v2}, Lcom/fasterxml/jackson/databind/DeserializationContext;->reportInputMismatch(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    :cond_0
    return-void
.end method

.method protected final deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 1
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 518
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->currentTokenId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 553
    :pswitch_0
    invoke-virtual {p0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->handledType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lcom/fasterxml/jackson/databind/DeserializationContext;->handleUnexpectedToken(Ljava/lang/Class;Lcom/fasterxml/jackson/core/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v0

    .line 524
    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    return-object v0

    .line 536
    :pswitch_2
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v0

    return-object v0

    .line 534
    :pswitch_3
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    return-object v0

    .line 532
    :pswitch_4
    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    return-object v0

    .line 530
    :pswitch_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromFloat(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    return-object v0

    .line 528
    :pswitch_6
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    return-object v0

    .line 526
    :pswitch_7
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v0

    return-object v0

    .line 522
    :pswitch_8
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObjectAtName(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v0

    return-object v0

    .line 520
    :pswitch_9
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected final deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;
    .locals 3
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 432
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v0

    .line 434
    .local v0, "node":Lcom/fasterxml/jackson/databind/node/ArrayNode;
    :goto_0
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextToken()Lcom/fasterxml/jackson/core/JsonToken;

    move-result-object v1

    .line 435
    .local v1, "t":Lcom/fasterxml/jackson/core/JsonToken;
    invoke-virtual {v1}, Lcom/fasterxml/jackson/core/JsonToken;->id()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 463
    :pswitch_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    goto :goto_1

    .line 445
    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 446
    goto :goto_1

    .line 460
    :pswitch_2
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 461
    goto :goto_1

    .line 457
    :pswitch_3
    const/4 v2, 0x0

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 458
    goto :goto_1

    .line 454
    :pswitch_4
    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 455
    goto :goto_1

    .line 451
    :pswitch_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 452
    goto :goto_1

    .line 448
    :pswitch_6
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 449
    goto :goto_1

    .line 443
    :pswitch_7
    return-object v0

    .line 440
    :pswitch_8
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 441
    goto :goto_1

    .line 437
    :pswitch_9
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 438
    nop

    .line 466
    .end local v1    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    :goto_1
    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected final deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .locals 9
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v5

    .line 249
    .local v5, "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextFieldName()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 250
    .local v4, "key":Ljava/lang/String;
    :goto_0
    if-eqz v4, :cond_2

    .line 252
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextToken()Lcom/fasterxml/jackson/core/JsonToken;

    move-result-object v0

    .line 253
    .local v0, "t":Lcom/fasterxml/jackson/core/JsonToken;
    if-nez v0, :cond_0

    .line 254
    sget-object v0, Lcom/fasterxml/jackson/core/JsonToken;->NOT_AVAILABLE:Lcom/fasterxml/jackson/core/JsonToken;

    move-object v8, v0

    goto :goto_1

    .line 253
    :cond_0
    move-object v8, v0

    .line 256
    .end local v0    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    .local v8, "t":Lcom/fasterxml/jackson/core/JsonToken;
    :goto_1
    invoke-virtual {v8}, Lcom/fasterxml/jackson/core/JsonToken;->id()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 282
    :pswitch_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    move-object v7, v0

    .local v0, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    goto :goto_2

    .line 264
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 265
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 279
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_2
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v0

    .line 280
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 276
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_3
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    .line 277
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 273
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_4
    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    .line 274
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 270
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 271
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 267
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_6
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v0

    .line 268
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 261
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_7
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v0

    .line 262
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 258
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_8
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v0

    .line 259
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    .line 284
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    .local v7, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :goto_2
    invoke-virtual {v5, v4, v7}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->replace(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    .line 285
    .local v6, "old":Lcom/fasterxml/jackson/databind/JsonNode;
    if-eqz v6, :cond_1

    .line 286
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .local v1, "p":Lcom/fasterxml/jackson/core/JsonParser;
    .local v2, "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .local v3, "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    invoke-virtual/range {v0 .. v7}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_handleDuplicateField(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;Ljava/lang/String;Lcom/fasterxml/jackson/databind/node/ObjectNode;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)V

    goto :goto_3

    .line 285
    .end local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :cond_1
    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 250
    .end local v6    # "old":Lcom/fasterxml/jackson/databind/JsonNode;
    .end local v7    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    .end local v8    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :goto_3
    invoke-virtual {v1}, Lcom/fasterxml/jackson/core/JsonParser;->nextFieldName()Ljava/lang/String;

    move-result-object v4

    move-object p1, v1

    move-object p2, v2

    move-object p3, v3

    goto :goto_0

    .line 290
    .end local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :cond_2
    return-object v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected final deserializeObjectAtName(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .locals 9
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "nodeFactory"    # Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 302
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v5

    .line 303
    .local v5, "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 304
    .local v4, "key":Ljava/lang/String;
    :goto_0
    if-eqz v4, :cond_2

    .line 306
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextToken()Lcom/fasterxml/jackson/core/JsonToken;

    move-result-object v0

    .line 307
    .local v0, "t":Lcom/fasterxml/jackson/core/JsonToken;
    if-nez v0, :cond_0

    .line 308
    sget-object v0, Lcom/fasterxml/jackson/core/JsonToken;->NOT_AVAILABLE:Lcom/fasterxml/jackson/core/JsonToken;

    move-object v8, v0

    goto :goto_1

    .line 307
    :cond_0
    move-object v8, v0

    .line 310
    .end local v0    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    .local v8, "t":Lcom/fasterxml/jackson/core/JsonToken;
    :goto_1
    invoke-virtual {v8}, Lcom/fasterxml/jackson/core/JsonToken;->id()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 336
    :pswitch_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    move-object v7, v0

    .local v0, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    goto :goto_2

    .line 318
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 319
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 333
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_2
    invoke-virtual {p3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v0

    .line 334
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 330
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_3
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    .line 331
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 327
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_4
    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v0

    .line 328
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 324
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 325
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 321
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_6
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v0

    .line 322
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 315
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_7
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v0

    .line 316
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    goto :goto_2

    .line 312
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_8
    invoke-virtual {p0, p1, p2, p3}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v0

    .line 313
    .restart local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v7, v0

    .line 338
    .end local v0    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    .local v7, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :goto_2
    invoke-virtual {v5, v4, v7}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->replace(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    .line 339
    .local v6, "old":Lcom/fasterxml/jackson/databind/JsonNode;
    if-eqz v6, :cond_1

    .line 340
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .local v1, "p":Lcom/fasterxml/jackson/core/JsonParser;
    .local v2, "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .local v3, "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    invoke-virtual/range {v0 .. v7}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_handleDuplicateField(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;Ljava/lang/String;Lcom/fasterxml/jackson/databind/node/ObjectNode;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)V

    goto :goto_3

    .line 339
    .end local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :cond_1
    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 304
    .end local v6    # "old":Lcom/fasterxml/jackson/databind/JsonNode;
    .end local v7    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    .end local v8    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :goto_3
    invoke-virtual {v1}, Lcom/fasterxml/jackson/core/JsonParser;->nextFieldName()Ljava/lang/String;

    move-result-object v4

    move-object p1, v1

    move-object p2, v2

    move-object p3, v3

    goto :goto_0

    .line 344
    .end local v1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :cond_2
    return-object v5

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public deserializeWithType(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/jsontype/TypeDeserializer;)Ljava/lang/Object;
    .locals 1
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "typeDeserializer"    # Lcom/fasterxml/jackson/databind/jsontype/TypeDeserializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p3, p1, p2}, Lcom/fasterxml/jackson/databind/jsontype/TypeDeserializer;->deserializeTypedFromAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public isCachable()Z
    .locals 1

    .line 192
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    const/4 v0, 0x1

    return v0
.end method

.method public supportsUpdate(Lcom/fasterxml/jackson/databind/DeserializationConfig;)Ljava/lang/Boolean;
    .locals 1
    .param p1, "config"    # Lcom/fasterxml/jackson/databind/DeserializationConfig;

    .line 196
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    iget-object v0, p0, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_supportsUpdates:Ljava/lang/Boolean;

    return-object v0
.end method

.method protected final updateArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/ArrayNode;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 3
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "node"    # Lcom/fasterxml/jackson/databind/node/ArrayNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 478
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p2}, Lcom/fasterxml/jackson/databind/DeserializationContext;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v0

    .line 480
    .local v0, "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    :goto_0
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextToken()Lcom/fasterxml/jackson/core/JsonToken;

    move-result-object v1

    .line 481
    .local v1, "t":Lcom/fasterxml/jackson/core/JsonToken;
    invoke-virtual {v1}, Lcom/fasterxml/jackson/core/JsonToken;->id()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 509
    :pswitch_0
    invoke-virtual {p0, p1, p2, v0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    goto :goto_1

    .line 491
    :pswitch_1
    invoke-virtual {p0, p1, p2, v0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 492
    goto :goto_1

    .line 506
    :pswitch_2
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 507
    goto :goto_1

    .line 503
    :pswitch_3
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 504
    goto :goto_1

    .line 500
    :pswitch_4
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 501
    goto :goto_1

    .line 497
    :pswitch_5
    invoke-virtual {p0, p1, p2, v0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 498
    goto :goto_1

    .line 494
    :pswitch_6
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 495
    goto :goto_1

    .line 489
    :pswitch_7
    return-object p3

    .line 486
    :pswitch_8
    invoke-virtual {p0, p1, p2, v0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 487
    goto :goto_1

    .line 483
    :pswitch_9
    invoke-virtual {p0, p1, p2, v0}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v2

    invoke-virtual {p3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 484
    nop

    .line 512
    .end local v1    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    :goto_1
    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected final updateObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/ObjectNode;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 9
    .param p1, "p"    # Lcom/fasterxml/jackson/core/JsonParser;
    .param p2, "ctxt"    # Lcom/fasterxml/jackson/databind/DeserializationContext;
    .param p3, "node"    # Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    .local p0, "this":Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;, "Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer<TT;>;"
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->isExpectedStartObjectToken()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 358
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextFieldName()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .local v0, "key":Ljava/lang/String;
    goto :goto_0

    .line 360
    .end local v0    # "key":Ljava/lang/String;
    :cond_0
    sget-object v0, Lcom/fasterxml/jackson/core/JsonToken;->FIELD_NAME:Lcom/fasterxml/jackson/core/JsonToken;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/core/JsonParser;->hasToken(Lcom/fasterxml/jackson/core/JsonToken;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 361
    invoke-virtual {p0, p1, p2}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserialize(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v0

    .line 363
    :cond_1
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 365
    .local v5, "key":Ljava/lang/String;
    :goto_0
    if-eqz v5, :cond_8

    .line 367
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->nextToken()Lcom/fasterxml/jackson/core/JsonToken;

    move-result-object v0

    .line 370
    .local v0, "t":Lcom/fasterxml/jackson/core/JsonToken;
    invoke-virtual {p3, v5}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    .line 371
    .local v7, "old":Lcom/fasterxml/jackson/databind/JsonNode;
    if-eqz v7, :cond_5

    .line 372
    instance-of v1, v7, Lcom/fasterxml/jackson/databind/node/ObjectNode;

    if-eqz v1, :cond_3

    .line 373
    move-object v1, v7

    check-cast v1, Lcom/fasterxml/jackson/databind/node/ObjectNode;

    invoke-virtual {p0, p1, p2, v1}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->updateObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/ObjectNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 374
    .local v1, "newValue":Lcom/fasterxml/jackson/databind/JsonNode;
    if-eq v1, v7, :cond_2

    .line 375
    invoke-virtual {p3, v5, v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    goto/16 :goto_3

    .line 374
    :cond_2
    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    goto/16 :goto_3

    .line 379
    .end local v1    # "newValue":Lcom/fasterxml/jackson/databind/JsonNode;
    :cond_3
    instance-of v1, v7, Lcom/fasterxml/jackson/databind/node/ArrayNode;

    if-eqz v1, :cond_5

    .line 380
    move-object v1, v7

    check-cast v1, Lcom/fasterxml/jackson/databind/node/ArrayNode;

    invoke-virtual {p0, p1, p2, v1}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->updateArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/ArrayNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 381
    .restart local v1    # "newValue":Lcom/fasterxml/jackson/databind/JsonNode;
    if-eq v1, v7, :cond_4

    .line 382
    invoke-virtual {p3, v5, v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    goto/16 :goto_3

    .line 381
    :cond_4
    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    goto/16 :goto_3

    .line 387
    .end local v1    # "newValue":Lcom/fasterxml/jackson/databind/JsonNode;
    :cond_5
    if-nez v0, :cond_6

    .line 388
    sget-object v0, Lcom/fasterxml/jackson/core/JsonToken;->NOT_AVAILABLE:Lcom/fasterxml/jackson/core/JsonToken;

    .line 391
    :cond_6
    invoke-virtual {p2}, Lcom/fasterxml/jackson/databind/DeserializationContext;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v4

    .line 392
    .local v4, "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    invoke-virtual {v0}, Lcom/fasterxml/jackson/core/JsonToken;->id()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 418
    :pswitch_0
    invoke-virtual {p0, p1, p2, v4}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeAny(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    move-object v8, v1

    .local v1, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    goto :goto_1

    .line 400
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_1
    invoke-virtual {p0, p1, p2, v4}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromEmbedded(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 401
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 415
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_2
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->nullNode()Lcom/fasterxml/jackson/databind/node/NullNode;

    move-result-object v1

    .line 416
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 412
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_3
    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v1

    .line 413
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 409
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_4
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->booleanNode(Z)Lcom/fasterxml/jackson/databind/node/BooleanNode;

    move-result-object v1

    .line 410
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 406
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_5
    invoke-virtual {p0, p1, p2, v4}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_fromInt(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 407
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 403
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_6
    invoke-virtual {p1}, Lcom/fasterxml/jackson/core/JsonParser;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v1

    .line 404
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 397
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_7
    invoke-virtual {p0, p1, p2, v4}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeArray(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v1

    .line 398
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    goto :goto_1

    .line 394
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :pswitch_8
    invoke-virtual {p0, p1, p2, v4}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->deserializeObject(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v1

    .line 395
    .restart local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    move-object v8, v1

    .line 420
    .end local v1    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    .local v8, "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :goto_1
    if-eqz v7, :cond_7

    .line 421
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .local v2, "p":Lcom/fasterxml/jackson/core/JsonParser;
    .local v3, "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .local v6, "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    invoke-virtual/range {v1 .. v8}, Lcom/fasterxml/jackson/databind/deser/std/BaseNodeDeserializer;->_handleDuplicateField(Lcom/fasterxml/jackson/core/JsonParser;Lcom/fasterxml/jackson/databind/DeserializationContext;Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;Ljava/lang/String;Lcom/fasterxml/jackson/databind/node/ObjectNode;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)V

    goto :goto_2

    .line 420
    .end local v2    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v3    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v6    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    :cond_7
    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    .line 424
    .end local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local p3    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .restart local v2    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local v3    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local v6    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    :goto_2
    invoke-virtual {v6, v5, v8}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 365
    .end local v0    # "t":Lcom/fasterxml/jackson/core/JsonToken;
    .end local v4    # "nodeFactory":Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;
    .end local v7    # "old":Lcom/fasterxml/jackson/databind/JsonNode;
    .end local v8    # "value":Lcom/fasterxml/jackson/databind/JsonNode;
    :goto_3
    invoke-virtual {v2}, Lcom/fasterxml/jackson/core/JsonParser;->nextFieldName()Ljava/lang/String;

    move-result-object v5

    move-object p1, v2

    move-object p2, v3

    move-object p3, v6

    goto/16 :goto_0

    .line 426
    .end local v2    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .end local v3    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .end local v6    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .restart local p1    # "p":Lcom/fasterxml/jackson/core/JsonParser;
    .restart local p2    # "ctxt":Lcom/fasterxml/jackson/databind/DeserializationContext;
    .restart local p3    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    :cond_8
    move-object v6, p3

    .end local p3    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    .restart local v6    # "node":Lcom/fasterxml/jackson/databind/node/ObjectNode;
    return-object v6

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
