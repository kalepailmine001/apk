.class Lcom/nordnetab/chcp/main/events/PluginEventImpl;
.super Ljava/lang/Object;
.source "PluginEventImpl.java"

# interfaces
.implements Lcom/nordnetab/chcp/main/events/IPluginEvent;


# instance fields
.field private final data:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final error:Lcom/nordnetab/chcp/main/model/ChcpError;

.field private final eventName:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Lcom/nordnetab/chcp/main/model/ChcpError;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->eventName:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->error:Lcom/nordnetab/chcp/main/model/ChcpError;

    .line 34
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->data:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public data()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->data:Ljava/util/Map;

    return-object v0
.end method

.method public error()Lcom/nordnetab/chcp/main/model/ChcpError;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->error:Lcom/nordnetab/chcp/main/model/ChcpError;

    return-object v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/nordnetab/chcp/main/events/PluginEventImpl;->eventName:Ljava/lang/String;

    return-object v0
.end method
