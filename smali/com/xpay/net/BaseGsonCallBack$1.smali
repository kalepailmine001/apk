.class Lcom/xpay/net/BaseGsonCallBack$1;
.super Ljava/lang/Object;
.source "BaseGsonCallBack.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/BaseGsonCallBack;->onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/BaseGsonCallBack;

.field final synthetic val$call:Lokhttp3/Call;

.field final synthetic val$e:Ljava/io/IOException;


# direct methods
.method constructor <init>(Lcom/xpay/net/BaseGsonCallBack;Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/xpay/net/BaseGsonCallBack$1;->this$0:Lcom/xpay/net/BaseGsonCallBack;

    iput-object p2, p0, Lcom/xpay/net/BaseGsonCallBack$1;->val$call:Lokhttp3/Call;

    iput-object p3, p0, Lcom/xpay/net/BaseGsonCallBack$1;->val$e:Ljava/io/IOException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/xpay/net/BaseGsonCallBack$1;->val$call:Lokhttp3/Call;

    if-nez v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/xpay/net/BaseGsonCallBack$1;->this$0:Lcom/xpay/net/BaseGsonCallBack;

    const-string v1, ""

    const/16 v2, 0x194

    invoke-virtual {v0, v1, v2}, Lcom/xpay/net/BaseGsonCallBack;->onIntenalDealFailed(Ljava/lang/String;I)V

    goto :goto_0

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/xpay/net/BaseGsonCallBack$1;->this$0:Lcom/xpay/net/BaseGsonCallBack;

    iget-object v1, p0, Lcom/xpay/net/BaseGsonCallBack$1;->val$e:Ljava/io/IOException;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0xb

    invoke-virtual {v0, v1, v2}, Lcom/xpay/net/BaseGsonCallBack;->onIntenalDealFailed(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method
