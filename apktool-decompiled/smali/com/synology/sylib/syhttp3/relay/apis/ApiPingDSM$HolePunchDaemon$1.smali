.class Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;
.super Ljava/lang/Object;
.source "ApiPingDSM.java"

# interfaces
.implements Lcom/synology/synoholepunch/SynoPunchCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

.field final synthetic val$newPunchInfo:Lcom/synology/synoholepunch/PunchInfo;

.field final synthetic val$pim:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

.field final synthetic val$serverId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;Ljava/lang/String;Lcom/synology/synoholepunch/PunchInfo;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$pim:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$serverId:Ljava/lang/String;

    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$newPunchInfo:Lcom/synology/synoholepunch/PunchInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public URDClosed()V
    .locals 5

    const-string v0, "URD finished"

    const-string v1, "SynoPunch"

    .line 316
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$pim:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$serverId:Ljava/lang/String;

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v3, v3, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v3}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$400(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$newPunchInfo:Lcom/synology/synoholepunch/PunchInfo;

    invoke-virtual {v4}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->remove(Ljava/lang/String;Ljava/lang/String;I)V

    .line 318
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$202(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;I)I

    .line 319
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const-string v0, "URD closed"

    .line 320
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public URDConnected(I)V
    .locals 4

    .line 308
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "URD callback: %d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SynoPunch"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$202(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;I)I

    .line 310
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$pim:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$serverId:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v1, v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$400(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$newPunchInfo:Lcom/synology/synoholepunch/PunchInfo;

    invoke-virtual {p1, v0, v1, v2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->add(Ljava/lang/String;Ljava/lang/String;Lcom/synology/synoholepunch/PunchInfo;)V

    .line 311
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public URDIdleTimeout(II)V
    .locals 3

    const-string p2, "SynoPunch"

    const-string v0, "URD idleTimeout"

    .line 325
    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iget-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->val$pim:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    invoke-virtual {p2, p1}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getDaemonInfo(I)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 330
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$600(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lio/reactivex/Observer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;->this$1:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$600(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lio/reactivex/Observer;

    move-result-object v0

    new-instance v1, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;

    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->getServerID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->getServiceID()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, v2, p2, p1}, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Lio/reactivex/Observer;->onNext(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public URDLog(Ljava/lang/String;)V
    .locals 0

    .line 339
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    return-void
.end method
