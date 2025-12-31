.class public Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;
.super Lorg/apache/cordova/CordovaPlugin;
.source "GexWebBrowsePlugin.java"


# static fields
.field public static final CALLBACK_ERROR_CODE:I = 0x0

.field public static final CALLBACK_SUCCESS_CODE:I = 0x1

.field public static final ERROR_CODE_JSON:Ljava/lang/String; = "103"

.field public static final ERROR_CODE_PARAM:Ljava/lang/String; = "104"

.field public static final ERROR_CODE_STR:Ljava/lang/String; = "errorCode"

.field public static final ERROR_MESSAGE_JSON:Ljava/lang/String; = "Parsing json exceptions"

.field public static final ERROR_MESSAGE_PARAM:Ljava/lang/String; = "\u8c03\u7528\u539f\u751f\u65b9\u6cd5\u4f20\u5165\u53c2\u6570\u5f02\u5e38"

.field public static final ERROR_MESSAGE_STR:Ljava/lang/String; = "errorMessage"

.field public static final RESPONSE_CODE_STR:Ljava/lang/String; = "code"

.field public static final RESPONSE_DATA_STR:Ljava/lang/String; = "data"

.field public static final RESPONSE_ERROR_STR:Ljava/lang/String; = "error"

.field public static final RESPONSE_NATIVE_SUCESS_CODE:Ljava/lang/String; = "2"

.field public static final RESPONSE_SERVE_SUCESS_CODE:Ljava/lang/String; = "1"

.field public static final RESPONSE_SUCESS_NO_DATA_CODE:Ljava/lang/String; = "0"

.field public static final WEBVIEW_HEADER:Ljava/lang/String; = "webviewHeader"

.field public static final WEBVIEW_HTML:Ljava/lang/String; = "webviewHtml"

.field public static final WEBVIEW_TYPE:Ljava/lang/String; = "webviewType"

.field public static final WEBVIEW_URL:Ljava/lang/String; = "webviewUrl"

.field private static final WEB_CLICK_URL:Ljava/lang/String; = "clickUrl"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lorg/apache/cordova/CordovaPlugin;-><init>()V

    return-void
.end method

.method private handleWebData(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 169
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 170
    const-string v1, "clickUrl"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 172
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 173
    const-string v1, "code"

    const-string v2, "2"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v1, "data"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private openWebUrl(Lorg/json/JSONArray;Lorg/apache/cordova/CallbackContext;)V
    .locals 7

    const/4 v0, 0x0

    .line 93
    :try_start_0
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 95
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    .line 97
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    .line 99
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 100
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 101
    const-string v5, "system"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "selfSystem"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    iget-object v5, p0, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {v5}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v5

    const-class v6, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 109
    const-string v5, "webviewUrl"

    invoke-virtual {v4, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    const-string v2, "webviewType"

    invoke-virtual {v4, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    const-string v1, "webviewHtml"

    invoke-virtual {v4, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 112
    const-string v1, "webviewHeader"

    invoke-virtual {v4, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {p1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 102
    :cond_1
    :goto_0
    const-string p1, "android.intent.action.VIEW"

    invoke-virtual {v4, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 103
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 104
    invoke-virtual {v4, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 105
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->cordova:Lorg/apache/cordova/CordovaInterface;

    invoke-interface {p1}, Lorg/apache/cordova/CordovaInterface;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 116
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 117
    const-string p1, "103"

    const-string v1, "Parsing json exceptions"

    invoke-direct {p0, p1, v1}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->packetErrorData(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p2, v0, p1}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->sendJsMessage(Lorg/apache/cordova/CallbackContext;ILorg/json/JSONObject;)V

    :goto_1
    return-void
.end method

.method private packetErrorData(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 130
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 131
    const-string v1, "errorCode"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    const-string p1, "errorMessage"

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 134
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 135
    const-string v0, "error"

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    return-object p1
.end method

.method private sendJsMessage(Lorg/apache/cordova/CallbackContext;ILorg/json/JSONObject;)V
    .locals 1

    if-nez p2, :cond_0

    .line 148
    sget-object p2, Lorg/apache/cordova/PluginResult$Status;->ERROR:Lorg/apache/cordova/PluginResult$Status;

    goto :goto_0

    :cond_0
    sget-object p2, Lorg/apache/cordova/PluginResult$Status;->OK:Lorg/apache/cordova/PluginResult$Status;

    .line 149
    :goto_0
    new-instance v0, Lorg/apache/cordova/PluginResult;

    invoke-direct {v0, p2, p3}, Lorg/apache/cordova/PluginResult;-><init>(Lorg/apache/cordova/PluginResult$Status;Lorg/json/JSONObject;)V

    const/4 p2, 0x1

    .line 150
    invoke-virtual {v0, p2}, Lorg/apache/cordova/PluginResult;->setKeepCallback(Z)V

    .line 151
    invoke-virtual {p1, v0}, Lorg/apache/cordova/CallbackContext;->sendPluginResult(Lorg/apache/cordova/PluginResult;)V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/String;Lorg/json/JSONArray;Lorg/apache/cordova/CallbackContext;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 65
    const-string v0, "openWebUrl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 66
    new-instance p1, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    invoke-direct {p1}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;-><init>()V

    .line 67
    invoke-virtual {p1, p0, p3}, Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;->setPlugin(Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;Lorg/apache/cordova/CallbackContext;)V

    .line 68
    sput-object p1, Lcom/xpay/app/GlobalParams;->sJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    .line 69
    invoke-direct {p0, p2, p3}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->openWebUrl(Lorg/json/JSONArray;Lorg/apache/cordova/CallbackContext;)V

    return v1

    .line 71
    :cond_0
    const-string p3, "closeWebUrl"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 72
    invoke-static {}, Lcom/xpay/app/MyApplication;->getCurrentActivity()Landroid/app/Activity;

    move-result-object p1

    .line 73
    instance-of p2, p1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    if-eqz p2, :cond_1

    .line 74
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_1
    return v1

    .line 77
    :cond_2
    const-string p3, "sendJsContentToWeb"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_4

    .line 79
    invoke-virtual {p2, p3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-static {}, Lcom/xpay/app/MyApplication;->getCurrentActivity()Landroid/app/Activity;

    move-result-object p2

    .line 81
    instance-of p3, p2, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    if-eqz p3, :cond_3

    .line 82
    check-cast p2, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;

    .line 83
    invoke-virtual {p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadJSUrl(Ljava/lang/String;)V

    :cond_3
    return v1

    :cond_4
    return p3
.end method

.method public onDestroy()V
    .locals 1

    .line 180
    invoke-super {p0}, Lorg/apache/cordova/CordovaPlugin;->onDestroy()V

    const/4 v0, 0x0

    .line 181
    sput-object v0, Lcom/xpay/app/GlobalParams;->sJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    return-void
.end method

.method public webViewSendJsMessage(Lorg/apache/cordova/CallbackContext;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 157
    :try_start_0
    invoke-direct {p0, p2}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->handleWebData(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->sendJsMessage(Lorg/apache/cordova/CallbackContext;ILorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 159
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    .line 160
    const-string p2, "103"

    const-string v0, "Parsing json exceptions"

    invoke-direct {p0, p2, v0}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->packetErrorData(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcordova/plugin/GexWebBrowsePlugin/GexWebBrowsePlugin;->sendJsMessage(Lorg/apache/cordova/CallbackContext;ILorg/json/JSONObject;)V

    :cond_0
    :goto_0
    return-void
.end method
