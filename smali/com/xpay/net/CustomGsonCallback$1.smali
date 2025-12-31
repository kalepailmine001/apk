.class Lcom/xpay/net/CustomGsonCallback$1;
.super Ljava/lang/Object;
.source "CustomGsonCallback.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xpay/net/CustomGsonCallback;->onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xpay/net/CustomGsonCallback;

.field final synthetic val$finalJson:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/xpay/net/CustomGsonCallback;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lcom/xpay/net/CustomGsonCallback$1;->this$0:Lcom/xpay/net/CustomGsonCallback;

    iput-object p2, p0, Lcom/xpay/net/CustomGsonCallback$1;->val$finalJson:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/xpay/net/CustomGsonCallback$1;->this$0:Lcom/xpay/net/CustomGsonCallback;

    iget-object v1, p0, Lcom/xpay/net/CustomGsonCallback$1;->val$finalJson:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/xpay/net/CustomGsonCallback;->onSuccessJson(Ljava/lang/String;)V

    return-void
.end method
