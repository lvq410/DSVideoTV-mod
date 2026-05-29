.class Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;
.super Ljava/lang/Object;
.source "ApiPingDSM.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->holePunchCallable(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/lang/String;)Ljava/util/concurrent/Callable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

.field final synthetic val$protocol:Ljava/lang/String;

.field final synthetic val$servicePing:Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/lang/String;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->val$servicePing:Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->val$protocol:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 278
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 279
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$200(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->val$servicePing:Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->val$protocol:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$200(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)I

    move-result v2

    const/4 v3, 0x6

    const-string v4, "127.0.0.1"

    invoke-interface {v0, v1, v4, v2, v3}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v0

    .line 286
    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 275
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;->call()Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v0

    return-object v0
.end method
