.class Lcom/xpay/net/DefaultOkHttp$3;
.super Ljava/lang/Object;
.source "DefaultOkHttp.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/DefaultOkHttp;->download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/DefaultOkHttp;

.field final synthetic val$callback:Lcom/xpay/net/BtbCallBack;

.field final synthetic val$saveDir:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xpay/net/DefaultOkHttp;Lcom/xpay/net/BtbCallBack;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 337
    iput-object p1, p0, Lcom/xpay/net/DefaultOkHttp$3;->this$0:Lcom/xpay/net/DefaultOkHttp;

    iput-object p2, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$callback:Lcom/xpay/net/BtbCallBack;

    iput-object p3, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$saveDir:Ljava/lang/String;

    iput-object p4, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 340
    const-string v0, "xxx"

    invoke-virtual {p2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iget-object v0, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v0, p1, p2}, Lcom/xpay/net/BtbCallBack;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x800

    .line 348
    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 352
    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 354
    :try_start_1
    iget-object v3, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$saveDir:Ljava/lang/String;

    invoke-static {v3}, Lcom/xpay/net/OkHttp3Utils;->isExistDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 356
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$url:Ljava/lang/String;

    invoke-static {v5}, Lcom/xpay/net/OkHttp3Utils;->getNameFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 358
    :goto_0
    :try_start_2
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_0

    const/4 v4, 0x0

    .line 359
    invoke-virtual {v3, v0, v4, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 361
    :cond_0
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_2

    .line 367
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v3, v1

    :goto_1
    move-object v1, v2

    goto :goto_5

    :catch_1
    move-exception v0

    move-object v3, v1

    :goto_2
    move-object v1, v2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v3, v1

    goto :goto_5

    :catch_2
    move-exception v0

    move-object v3, v1

    .line 364
    :goto_3
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v1, :cond_1

    .line 367
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_1
    if-eqz v3, :cond_3

    .line 369
    :cond_2
    :goto_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 370
    :cond_3
    iget-object v0, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v0, p1, p2}, Lcom/xpay/net/BtbCallBack;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V

    return-void

    :catchall_3
    move-exception v0

    :goto_5
    if-eqz v1, :cond_4

    .line 367
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_4
    if-eqz v3, :cond_5

    .line 369
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 370
    :cond_5
    iget-object v1, p0, Lcom/xpay/net/DefaultOkHttp$3;->val$callback:Lcom/xpay/net/BtbCallBack;

    invoke-interface {v1, p1, p2}, Lcom/xpay/net/BtbCallBack;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V

    .line 371
    throw v0
.end method
