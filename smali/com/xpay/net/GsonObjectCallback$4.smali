.class Lcom/xpay/net/GsonObjectCallback$4;
.super Ljava/lang/Object;
.source "GsonObjectCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/GsonObjectCallback;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/GsonObjectCallback;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/xpay/net/GsonObjectCallback;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lcom/xpay/net/GsonObjectCallback$4;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iput-object p2, p0, Lcom/xpay/net/GsonObjectCallback$4;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/xpay/net/GsonObjectCallback$4;->this$0:Lcom/xpay/net/GsonObjectCallback;

    iget-object v1, p0, Lcom/xpay/net/GsonObjectCallback$4;->val$e:Ljava/lang/Exception;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xpay/net/GsonObjectCallback;->onError(Ljava/lang/String;)V

    return-void
.end method
