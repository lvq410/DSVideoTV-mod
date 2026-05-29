.class Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;
.super Ljava/lang/Object;
.source "PingPongServicePing.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->newCallable(Ljava/net/URL;I)Ljava/util/concurrent/Callable;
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
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;

.field final synthetic val$connectivity:I

.field final synthetic val$url:Ljava/net/URL;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;Ljava/net/URL;I)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->this$0:Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;

    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->val$url:Ljava/net/URL;

    iput p3, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->val$connectivity:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->this$0:Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->val$url:Ljava/net/URL;

    iget v2, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->val$connectivity:I

    invoke-static {v0, v1, v2}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->access$000(Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;Ljava/net/URL;I)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;->call()Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v0

    return-object v0
.end method
