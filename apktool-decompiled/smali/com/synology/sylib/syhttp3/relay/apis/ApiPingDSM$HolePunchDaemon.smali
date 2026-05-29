.class Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;
.super Ljava/lang/Object;
.source "ApiPingDSM.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HolePunchDaemon"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;


# direct methods
.method private constructor <init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;)V
    .locals 0

    .line 291
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;-><init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 295
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    move-result-object v0

    .line 296
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId()Ljava/lang/String;

    move-result-object v3

    .line 297
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$400(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getLastestPunchInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/synoholepunch/PunchInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 300
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-virtual {v1}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v1

    invoke-static {v0, v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$202(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;I)I

    .line 301
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_0

    .line 303
    :cond_0
    new-instance v2, Lcom/synology/synoholepunch/PunchInfo;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$500(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)I

    move-result v1

    const/16 v4, 0x1388

    const/16 v5, 0x12c

    invoke-direct {v2, v4, v5, v1}, Lcom/synology/synoholepunch/PunchInfo;-><init>(III)V

    .line 304
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getExternalIP()Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getUDPPunchPort()I

    move-result v5

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    .line 305
    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->access$400(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getServiceTypeFromID(Ljava/lang/String;)I

    move-result v6

    new-instance v7, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;

    invoke-direct {v7, p0, v0, v3, v2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon$1;-><init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;Ljava/lang/String;Lcom/synology/synoholepunch/PunchInfo;)V

    .line 304
    invoke-virtual/range {v2 .. v7}, Lcom/synology/synoholepunch/PunchInfo;->start(Ljava/lang/String;Ljava/lang/String;IILcom/synology/synoholepunch/SynoPunchCallback;)V

    :goto_0
    return-void
.end method
