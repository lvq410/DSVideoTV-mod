.class Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;
.super Ljava/lang/Object;
.source "RelayManager.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/RelayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CallRelayServersTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final api:Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/RelayManager;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/RelayManager;Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 346
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->api:Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;)Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;
    .locals 0

    .line 341
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->api:Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    return-object p0
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;
    .locals 6

    const/4 v0, 0x0

    .line 355
    :try_start_0
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->api:Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->call()Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 359
    :goto_0
    new-instance v2, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->api:Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->isCallChinaSite()Z

    move-result v4

    invoke-direct {v2, v3, v0, v1, v4}, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayManager;Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;Ljava/lang/Throwable;Z)V

    return-object v2
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 341
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->call()Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;

    move-result-object v0

    return-object v0
.end method
