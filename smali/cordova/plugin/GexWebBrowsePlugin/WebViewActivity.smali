.class public Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;
.super Landroid/app/Activity;
.source "WebViewActivity.java"


# static fields
.field private static final FILE_CAMERA_RESULT_CODE:I = 0x3ea

.field private static final FILE_CHOOSER_RESULT_CODE:I = 0x3e9

.field protected static final TAG:Ljava/lang/String; = "WebViewActivity"


# instance fields
.field bankList:[Ljava/lang/String;

.field blackList:[Ljava/lang/String;

.field private cameraFielPath:Ljava/lang/String;

.field private currentUrl:Ljava/lang/String;

.field historyUrls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private loadUrl:Ljava/lang/String;

.field private mBtnGet:Landroid/widget/Button;

.field private mDialog:Landroid/app/Dialog;

.field private mJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

.field private mLayoutBack:Landroid/widget/LinearLayout;

.field private mLayoutClose:Landroid/widget/LinearLayout;

.field private mLayoutWebView:Landroid/widget/LinearLayout;

.field private mProgress:Landroid/widget/ProgressBar;

.field private mTitleTextView:Landroid/widget/TextView;

.field private mType:Ljava/lang/String;

.field private mUploadCallbackAboveL:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mUploadMessage:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mWebView:Landroid/webkit/WebView;

.field whiteList:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 11

    .line 62
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 64
    const-string v9, "openApp.jdMobile://"

    const-string v10, "openapp.jdmobile://"

    const-string v0, "tmast://"

    const-string v1, "tbopen://"

    const-string v2, "taobao://"

    const-string v3, "alipayqr://"

    const-string v4, "alipays://"

    const-string v5, "wechat://"

    const-string v6, "weixin://"

    const-string v7, "mqq://"

    const-string v8, "mqqwpa://"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->whiteList:[Ljava/lang/String;

    .line 65
    const-string v0, "duxiaomanloan://"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->blackList:[Ljava/lang/String;

    .line 66
    const-string v0, "https://www.freecharge.in/upi"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->bankList:[Ljava/lang/String;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->historyUrls:Ljava/util/List;

    .line 84
    const-string v0, ""

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->currentUrl:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    return-object p0
.end method

.method static synthetic access$200(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->downloadApk(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/TextView;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mTitleTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mProgress:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$500(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$502(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 62
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$600(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->openImageChooserActivity()V

    return-void
.end method

.method static synthetic access$700(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 62
    iget-object p0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$702(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 62
    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method static synthetic access$800(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->takeCamera()V

    return-void
.end method

.method static synthetic access$900(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->takePhoto()V

    return-void
.end method

.method private closeDialog()V
    .locals 1

    .line 188
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    :cond_0
    return-void
.end method

.method private downloadApk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 585
    invoke-static {p0}, Lcom/xpay/net/OkHttp3Utils;->tag(Ljava/lang/Object;)Lcom/xpay/net/OkHttp3Utils;

    invoke-static {}, Lcom/xpay/net/OkHttp3Utils;->getInstance()Lcom/xpay/net/OkHttp3Utils;

    new-instance v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;

    invoke-direct {v0, p0, p2, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$7;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p2, v0}, Lcom/xpay/net/OkHttp3Utils;->download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V

    return-void
.end method

.method public static hasFile(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 707
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 708
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x1

    return p0

    :catch_0
    return v0
.end method

.method private loadData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 195
    invoke-static {p0}, Landroid/webkit/CookieSyncManager;->createInstance(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;

    .line 196
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 198
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 199
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V

    .line 200
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    const-string v4, "text/html"

    const-string v5, "UTF-8"

    move-object v2, p1

    move-object v3, p2

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private onActivityResultAboveL(Landroid/content/Intent;)V
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 774
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v1

    .line 775
    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 777
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v3

    new-array v3, v3, [Landroid/net/Uri;

    move v4, v2

    .line 778
    :goto_0
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 779
    invoke-virtual {p1, v4}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    .line 780
    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    move-object v3, v0

    :cond_1
    if-eqz v1, :cond_3

    .line 784
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v1, 0x1

    new-array v3, v1, [Landroid/net/Uri;

    aput-object p1, v3, v2

    goto :goto_1

    :cond_2
    move-object v3, v0

    .line 786
    :cond_3
    :goto_1
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    invoke-interface {p1, v3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 787
    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    return-void
.end method

.method private openImageChooserActivity()V
    .locals 5

    .line 645
    const-string v0, "gallery"

    const-string v1, "cancel"

    const-string v2, "photo"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 646
    new-instance v1, Lcom/tbruyelle/rxpermissions2/RxPermissions;

    invoke-direct {v1, p0}, Lcom/tbruyelle/rxpermissions2/RxPermissions;-><init>(Landroid/app/Activity;)V

    .line 647
    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v4, "android.permission.CAMERA"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tbruyelle/rxpermissions2/RxPermissions;->request([Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;

    invoke-direct {v2, p0, v0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$8;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;[Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private static putParams(Ljava/util/Map;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 627
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "null"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 630
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 632
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p1

    .line 633
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 634
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 635
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 636
    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 639
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private takeCamera()V
    .locals 3

    .line 689
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 690
    const-string v1, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 696
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/upload.jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->cameraFielPath:Ljava/lang/String;

    .line 697
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->cameraFielPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 698
    const-string v2, "output"

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/16 v1, 0x3ea

    .line 699
    invoke-virtual {p0, v0, v1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method private takePhoto()V
    .locals 2

    .line 681
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 682
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 683
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 684
    const-string v1, "Image Chooser"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-virtual {p0, v0, v1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public backPressed()V
    .locals 2

    .line 213
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "selfFileUrl"

    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->finish()V

    :goto_0
    return-void
.end method

.method public initWebView()V
    .locals 4

    .line 235
    new-instance v0, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    .line 236
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 237
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutWebView:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 239
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 241
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 242
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    const/4 v2, 0x0

    .line 243
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 247
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 251
    sget-object v3, Landroid/webkit/WebSettings$LayoutAlgorithm;->NARROW_COLUMNS:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 255
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 259
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 270
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    const/4 v3, 0x2

    .line 280
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 285
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 291
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 295
    const-string v3, "utf-8"

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    const/16 v3, 0x64

    .line 299
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 303
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 316
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 318
    invoke-static {}, Lcom/xpay/utils/CommonUtils;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 320
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    const-string v3, "android"

    invoke-virtual {v0, v2, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 324
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 325
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 326
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 327
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;

    invoke-direct {v1, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$4;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 356
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;

    invoke-direct {v1, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$5;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 417
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;

    invoke-direct {v1, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$6;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$cordova-plugin-GexWebBrowsePlugin-WebViewActivity(Landroid/view/View;)V
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->finish()V

    return-void
.end method

.method public loadJSUrl(Ljava/lang/String;)V
    .locals 2

    .line 178
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 179
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$3;

    invoke-direct {v1, p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$3;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 722
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 726
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_3

    .line 728
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_1

    .line 729
    invoke-interface {p1, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 730
    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    .line 732
    :cond_1
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    if-eqz p1, :cond_2

    .line 733
    invoke-interface {p1, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 734
    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    :cond_2
    return-void

    :cond_3
    const/16 p2, 0x3ea

    if-ne p1, p2, :cond_7

    if-eqz p3, :cond_4

    .line 740
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 741
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    :cond_4
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_5

    .line 743
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->cameraFielPath:Ljava/lang/String;

    invoke-static {p2}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->hasFile(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 744
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->cameraFielPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 746
    :cond_5
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    if-eqz p2, :cond_6

    if-eqz p1, :cond_6

    const/4 p3, 0x1

    .line 747
    new-array p3, p3, [Landroid/net/Uri;

    const/4 v0, 0x0

    aput-object p1, p3, v0

    invoke-interface {p2, p3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 748
    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    goto :goto_2

    .line 749
    :cond_6
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    if-eqz p2, :cond_a

    .line 750
    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 751
    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    goto :goto_2

    :cond_7
    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_a

    if-eqz p3, :cond_8

    .line 755
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    goto :goto_1

    :cond_8
    move-object p1, v1

    .line 757
    :goto_1
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadCallbackAboveL:Landroid/webkit/ValueCallback;

    if-eqz p2, :cond_9

    .line 758
    invoke-direct {p0, p3}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->onActivityResultAboveL(Landroid/content/Intent;)V

    goto :goto_2

    .line 759
    :cond_9
    iget-object p2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    if-eqz p2, :cond_a

    .line 760
    invoke-interface {p2, p1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 761
    iput-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mUploadMessage:Landroid/webkit/ValueCallback;

    :cond_a
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 206
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->backPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 104
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 105
    sget p1, Lcom/penguin/pay/app/R$layout;->gex_web_view_layout:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->setContentView(I)V

    .line 106
    invoke-static {p0}, Lcom/xpay/app/MyApplication;->addCurrentActivity(Landroid/app/Activity;)V

    .line 107
    sget p1, Lcom/penguin/pay/app/R$id;->layout_webview:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutWebView:Landroid/widget/LinearLayout;

    .line 108
    sget p1, Lcom/penguin/pay/app/R$id;->main_title_h5:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mTitleTextView:Landroid/widget/TextView;

    .line 109
    sget p1, Lcom/penguin/pay/app/R$id;->web_load_progress:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mProgress:Landroid/widget/ProgressBar;

    .line 110
    sget p1, Lcom/penguin/pay/app/R$id;->main_back_h5:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutBack:Landroid/widget/LinearLayout;

    .line 111
    sget p1, Lcom/penguin/pay/app/R$id;->main_close_h5:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutClose:Landroid/widget/LinearLayout;

    .line 112
    sget p1, Lcom/penguin/pay/app/R$id;->get_button:I

    invoke-virtual {p0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mBtnGet:Landroid/widget/Button;

    .line 113
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutClose:Landroid/widget/LinearLayout;

    new-instance v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$$ExternalSyntheticLambda0;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutBack:Landroid/widget/LinearLayout;

    new-instance v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$1;

    invoke-direct {v0, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$1;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mBtnGet:Landroid/widget/Button;

    new-instance v0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;

    invoke-direct {v0, p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity$2;-><init>(Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->initWebView()V

    .line 160
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "webviewUrl"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadUrl:Ljava/lang/String;

    .line 161
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "webviewHeader"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 162
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "webviewHtml"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-virtual {p0}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "webviewType"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mType:Ljava/lang/String;

    .line 165
    sget-object v0, Lcom/xpay/app/GlobalParams;->sJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    .line 166
    const-string v0, "selfUrl"

    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 167
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 168
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 169
    :cond_0
    const-string v0, "selfFileUrl"

    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 170
    iget-object p1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 172
    :cond_1
    iget-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadUrl:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->loadData(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 222
    invoke-static {p0}, Lcom/xpay/app/MyApplication;->removeActivity(Landroid/app/Activity;)V

    const/4 v0, 0x0

    .line 223
    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mJavaScriptManager:Lcordova/plugin/GexWebBrowsePlugin/JavaScriptManager;

    .line 224
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 225
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->historyUrls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 226
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mLayoutWebView:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 227
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V

    .line 228
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->removeAllViews()V

    .line 229
    iget-object v1, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    .line 230
    iput-object v0, p0, Lcordova/plugin/GexWebBrowsePlugin/WebViewActivity;->mWebView:Landroid/webkit/WebView;

    return-void
.end method
