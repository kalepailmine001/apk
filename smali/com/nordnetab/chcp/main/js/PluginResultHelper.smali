.class public Lcom/nordnetab/chcp/main/js/PluginResultHelper;
.super Ljava/lang/Object;
.source "PluginResultHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nordnetab/chcp/main/js/PluginResultHelper$JsParams;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createDataNode(Ljava/util/Map;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/fasterxml/jackson/databind/JsonNode;"
        }
    .end annotation

    .line 74
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 75
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v1

    .line 77
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    .line 78
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 79
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private static createErrorNode(ILjava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;
    .locals 3

    .line 91
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 93
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v1

    .line 94
    const-string v2, "code"

    invoke-virtual {v0, p0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->numberNode(I)Lcom/fasterxml/jackson/databind/node/NumericNode;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 95
    const-string p0, "description"

    invoke-virtual {v0, p1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    return-object v1
.end method

.method public static createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/nordnetab/chcp/main/model/ChcpError;",
            ")",
            "Lorg/apache/cordova/PluginResult;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 61
    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/model/ChcpError;->getErrorCode()I

    move-result v1

    invoke-virtual {p2}, Lcom/nordnetab/chcp/main/model/ChcpError;->getErrorDescription()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createErrorNode(ILjava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 64
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 65
    invoke-static {p1}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createDataNode(Ljava/util/Map;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 68
    :cond_1
    invoke-static {p0, v0, p2}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->getResult(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)Lorg/apache/cordova/PluginResult;

    move-result-object p0

    return-object p0
.end method

.method private static getResult(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;Lcom/fasterxml/jackson/databind/JsonNode;)Lorg/apache/cordova/PluginResult;
    .locals 3

    .line 101
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 103
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v1

    if-eqz p0, :cond_0

    .line 105
    const-string v2, "action"

    invoke-virtual {v0, p0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    :cond_0
    if-eqz p1, :cond_1

    .line 109
    const-string p0, "data"

    invoke-virtual {v1, p0, p1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    :cond_1
    if-eqz p2, :cond_2

    .line 113
    const-string p0, "error"

    invoke-virtual {v1, p0, p2}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 116
    :cond_2
    new-instance p0, Lorg/apache/cordova/PluginResult;

    sget-object p1, Lorg/apache/cordova/PluginResult$Status;->OK:Lorg/apache/cordova/PluginResult$Status;

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/apache/cordova/PluginResult;-><init>(Lorg/apache/cordova/PluginResult$Status;Ljava/lang/String;)V

    return-object p0
.end method

.method public static pluginResultFromEvent(Lcom/nordnetab/chcp/main/events/IPluginEvent;)Lorg/apache/cordova/PluginResult;
    .locals 2

    .line 49
    invoke-interface {p0}, Lcom/nordnetab/chcp/main/events/IPluginEvent;->name()Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-interface {p0}, Lcom/nordnetab/chcp/main/events/IPluginEvent;->data()Ljava/util/Map;

    move-result-object v1

    .line 51
    invoke-interface {p0}, Lcom/nordnetab/chcp/main/events/IPluginEvent;->error()Lcom/nordnetab/chcp/main/model/ChcpError;

    move-result-object p0

    .line 53
    invoke-static {v0, v1, p0}, Lcom/nordnetab/chcp/main/js/PluginResultHelper;->createPluginResult(Ljava/lang/String;Ljava/util/Map;Lcom/nordnetab/chcp/main/model/ChcpError;)Lorg/apache/cordova/PluginResult;

    move-result-object p0

    return-object p0
.end method
