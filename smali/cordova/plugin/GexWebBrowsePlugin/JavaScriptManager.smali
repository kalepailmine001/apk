.class public Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;
.super Ljava/lang/Object;
.source "JavaScriptManager.java"


# instance fields
.field private mCallbackContext:Lorg/apache/cordova/CallbackContext;

.field private mGexWebBrowsePlugin:Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destoryData()V
    .locals 1

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mCallbackContext:Lorg/apache/cordova/CallbackContext;

    return-void
.end method

.method public getPlugin()Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;
    .locals 1

    .line 24
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mGexWebBrowsePlugin:Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;

    return-object v0
.end method

.method public jsCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "testapp:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "backFunc="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 36
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "jsCall returnUrl = "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 37
    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    return-void
.end method

.method public jsCallGo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "testapp:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "backFunc=0"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 44
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "jsCallGo returnUrl = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    return-void
.end method

.method public sendCallBackMessage(Ljava/lang/String;)V
    .locals 2

    .line 58
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mGexWebBrowsePlugin:Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;

    if-eqz v0, :cond_0

    .line 59
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mCallbackContext:Lorg/apache/cordova/CallbackContext;

    invoke-virtual {v0, v1, p1}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->webViewSendJsMessage(Lorg/apache/cordova/CallbackContext;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setPlugin(Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;Lorg/apache/cordova/CallbackContext;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mGexWebBrowsePlugin:Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;

    .line 29
    iput-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->mCallbackContext:Lorg/apache/cordova/CallbackContext;

    return-void
.end method

.method public webCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 52
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "testapp:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "backFunc=0"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 53
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "webCall returnUrl = "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->sendCallBackMessage(Ljava/lang/String;)V

    return-void
.end method
