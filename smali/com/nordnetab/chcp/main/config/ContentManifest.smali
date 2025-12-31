.class public Lcom/nordnetab/chcp/main/config/ContentManifest;
.super Ljava/lang/Object;
.source "ContentManifest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nordnetab/chcp/main/config/ContentManifest$JsonKeys;
    }
.end annotation


# instance fields
.field private final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/nordnetab/chcp/main/model/ManifestFile;",
            ">;"
        }
    .end annotation
.end field

.field private jsonString:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->files:Ljava/util/List;

    return-void
.end method

.method public static fromJson(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/ContentManifest;
    .locals 6

    .line 41
    new-instance v0, Lcom/nordnetab/chcp/main/config/ContentManifest;

    invoke-direct {v0}, Lcom/nordnetab/chcp/main/config/ContentManifest;-><init>()V

    .line 43
    :try_start_0
    new-instance v1, Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-direct {v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;-><init>()V

    invoke-virtual {v1, p0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 44
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 45
    const-string v3, "file"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    .line 46
    const-string v4, "hash"

    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    .line 47
    iget-object v4, v0, Lcom/nordnetab/chcp/main/config/ContentManifest;->files:Ljava/util/List;

    new-instance v5, Lcom/nordnetab/chcp/main/model/ManifestFile;

    invoke-direct {v5, v3, v2}, Lcom/nordnetab/chcp/main/model/ManifestFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 50
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 53
    :cond_0
    iput-object p0, v0, Lcom/nordnetab/chcp/main/config/ContentManifest;->jsonString:Ljava/lang/String;

    return-object v0
.end method

.method private generateJson()Ljava/lang/String;
    .locals 7

    .line 73
    sget-object v0, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->instance:Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    .line 74
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v1

    .line 75
    iget-object v2, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 76
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v4

    .line 77
    iget-object v5, v3, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v5

    const-string v6, "file"

    invoke-virtual {v4, v6, v5}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 78
    iget-object v3, v3, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->textNode(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/TextNode;

    move-result-object v3

    const-string v5, "hash"

    invoke-virtual {v4, v5, v3}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 79
    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    goto :goto_0

    .line 82
    :cond_0
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public calculateDifference(Lcom/nordnetab/chcp/main/config/ContentManifest;)Lcom/nordnetab/chcp/main/model/ManifestDiff;
    .locals 11

    .line 114
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->files:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ContentManifest;->getFiles()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 116
    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/ContentManifest;->getFiles()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 118
    :goto_0
    new-instance v1, Lcom/nordnetab/chcp/main/model/ManifestDiff;

    invoke-direct {v1}, Lcom/nordnetab/chcp/main/model/ManifestDiff;-><init>()V

    .line 119
    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/ManifestDiff;->changedFiles()Ljava/util/List;

    move-result-object v2

    .line 120
    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/ManifestDiff;->deletedFiles()Ljava/util/List;

    move-result-object v3

    .line 121
    invoke-virtual {v1}, Lcom/nordnetab/chcp/main/model/ManifestDiff;->addedFiles()Ljava/util/List;

    move-result-object v4

    .line 125
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 127
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 128
    iget-object v9, v6, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    iget-object v10, v8, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 130
    iget-object v7, v8, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    iget-object v6, v6, Lcom/nordnetab/chcp/main/model/ManifestFile;->hash:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 131
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 138
    :cond_3
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 143
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 145
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/nordnetab/chcp/main/model/ManifestFile;

    .line 146
    iget-object v6, v2, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/nordnetab/chcp/main/model/ManifestFile;->name:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_2

    .line 152
    :cond_6
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    return-object v1
.end method

.method public getFiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/nordnetab/chcp/main/model/ManifestFile;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->files:Ljava/util/List;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->jsonString:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    invoke-direct {p0}, Lcom/nordnetab/chcp/main/config/ContentManifest;->generateJson()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->jsonString:Ljava/lang/String;

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/config/ContentManifest;->jsonString:Ljava/lang/String;

    return-object v0
.end method
