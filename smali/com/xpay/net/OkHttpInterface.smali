.class public interface abstract Lcom/xpay/net/OkHttpInterface;
.super Ljava/lang/Object;
.source "OkHttpInterface.java"


# virtual methods
.method public abstract cancel(Ljava/lang/Object;)V
.end method

.method public abstract doDelete(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doGet(Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
.end method

.method public abstract doGet(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doGetHeadParams(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doPost(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doPostAddParamsToUrl(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doPostJson(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
.end method

.method public abstract doPostObject(Ljava/lang/String;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doPostPic(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract doPostPicOSS(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Lcom/xpay/net/BtbCallBack;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/xpay/net/BtbCallBack;",
            ")V"
        }
    .end annotation
.end method

.method public abstract download(Ljava/lang/String;Ljava/lang/String;Lcom/xpay/net/BtbCallBack;)V
.end method

.method public abstract setCancel(Z)V
.end method

.method public abstract setLoading(Z)V
.end method

.method public abstract tag(Ljava/lang/Object;)V
.end method
