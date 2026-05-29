.class public Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;
.super Ljava/lang/Object;
.source "ApiPingDSM.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;
    }
.end annotation


# static fields
.field private static final HOLE_PUNCH_IDLE_TIMEOUT:I = 0x12c

.field private static final HOLE_PUNCH_TIMEOUT:I = 0x1388

.field private static final TAG:Ljava/lang/String; = "ApiPingDSM"

.field private static final mDaemonThreadNum:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mHolePunchDoneSignal:Ljava/util/concurrent/CountDownLatch;

.field private mObserverPunchIdleTimeout:Lio/reactivex/Observer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observer<",
            "Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mPingPath:Ljava/lang/String;

.field private mPunchPort:I

.field private mPunchSiteRegion:I

.field private final mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

.field private final mServiceId:Ljava/lang/String;

.field private final mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

.field private mUseHolePunch:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 45
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mDaemonThreadNum:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;ZILio/reactivex/Observer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;",
            "Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZI",
            "Lio/reactivex/Observer<",
            "Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 53
    iput v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPunchPort:I

    .line 62
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    .line 63
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    .line 64
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    .line 65
    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPingPath:Ljava/lang/String;

    .line 66
    iput-boolean p5, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mUseHolePunch:Z

    .line 67
    iput-object p7, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mObserverPunchIdleTimeout:Lio/reactivex/Observer;

    .line 68
    iput p6, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPunchSiteRegion:I

    return-void
.end method

.method static synthetic access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mHolePunchDoneSignal:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPunchPort:I

    return p0
.end method

.method static synthetic access$202(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;I)I
    .locals 0

    .line 39
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPunchPort:I

    return p1
.end method

.method static synthetic access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPunchSiteRegion:I

    return p0
.end method

.method static synthetic access$600(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;)Lio/reactivex/Observer;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mObserverPunchIdleTimeout:Lio/reactivex/Observer;

    return-object p0
.end method

.method private composeExternalService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;",
            "Ljava/util/concurrent/CompletionService<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;)",
            "Ljava/util/concurrent/atomic/AtomicInteger;"
        }
    .end annotation

    .line 199
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 200
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 201
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getPort()I

    move-result v2

    .line 204
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getExternalIP()Ljava/lang/String;

    move-result-object v3

    .line 205
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getExtPort()I

    move-result v4

    if-nez v4, :cond_0

    move v4, v2

    :cond_0
    const/4 v5, 0x5

    .line 210
    invoke-interface {p1, v1, v3, v4, v5}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v3

    .line 211
    invoke-interface {p2, v3}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 212
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 215
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getIPv6Tunnels()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 216
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getIPv6Tunnels()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/Inet6Address;

    .line 217
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/Inet6Address;->getHostAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 218
    invoke-interface {p1, v1, v4, v2, v5}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v4

    .line 219
    invoke-interface {p2, v4}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 220
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private composeHolePunchService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;",
            "Ljava/util/concurrent/CompletionService<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;)",
            "Ljava/util/concurrent/atomic/AtomicInteger;"
        }
    .end annotation

    .line 228
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 229
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 232
    iget-boolean v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mUseHolePunch:Z

    if-eqz v2, :cond_0

    .line 233
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mHolePunchDoneSignal:Ljava/util/concurrent/CountDownLatch;

    .line 234
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$HolePunchDaemon;-><init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HolePunchDaemon #"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mDaemonThreadNum:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 235
    invoke-virtual {v2, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 236
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 238
    invoke-direct {p0, p1, v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->holePunchCallable(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/lang/String;)Ljava/util/concurrent/Callable;

    move-result-object p1

    .line 239
    invoke-interface {p2, p1}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 240
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_0
    return-object v0
.end method

.method private composeHostnameService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;",
            "Ljava/util/concurrent/CompletionService<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;)",
            "Ljava/util/concurrent/atomic/AtomicInteger;"
        }
    .end annotation

    .line 174
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 175
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 176
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getPort()I

    move-result v2

    .line 179
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getDDNS()Ljava/lang/String;

    move-result-object v3

    .line 180
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 181
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ddns: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x3

    .line 182
    invoke-interface {p1, v1, v3, v2, v4}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v3

    .line 183
    invoke-interface {p2, v3}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 184
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 187
    :cond_0
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getFQDN()Ljava/lang/String;

    move-result-object v3

    .line 188
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 189
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "fqdn: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x4

    .line 190
    invoke-interface {p1, v1, v3, v2, v4}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object p1

    .line 191
    invoke-interface {p2, p1}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 192
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_1
    return-object v0
.end method

.method private composeInternalService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;",
            "Ljava/util/concurrent/CompletionService<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;)",
            "Ljava/util/concurrent/atomic/AtomicInteger;"
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 142
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-static {v2}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 143
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getPort()I

    move-result v3

    .line 146
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getInterfaceInfos()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 148
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;

    .line 150
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->getIP()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-interface {p1, v2, v6, v3, v7}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v6

    .line 151
    invoke-interface {p2, v6}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 152
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 155
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->getIPv6s()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 156
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->getIPv6s()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/net/Inet6Address;

    .line 157
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/Inet6Address;->getHostAddress()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 158
    invoke-virtual {v6}, Ljava/net/Inet6Address;->isAnyLocalAddress()Z

    move-result v9

    if-nez v9, :cond_2

    .line 159
    invoke-virtual {v6}, Ljava/net/Inet6Address;->isLinkLocalAddress()Z

    move-result v9

    if-nez v9, :cond_2

    .line 160
    invoke-virtual {v6}, Ljava/net/Inet6Address;->isSiteLocalAddress()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v6, 0x1

    :goto_2
    if-eqz v6, :cond_3

    const/4 v6, 0x2

    goto :goto_3

    :cond_3
    const/4 v6, 0x5

    .line 162
    :goto_3
    invoke-interface {p1, v2, v8, v3, v6}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object v6

    .line 163
    invoke-interface {p2, v6}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 164
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private holePunchCallable(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/lang/String;)Ljava/util/concurrent/Callable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Callable<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;"
        }
    .end annotation

    .line 275
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM$1;-><init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/lang/String;)V

    return-object v0
.end method

.method private takeService(Ljava/util/concurrent/CompletionService;Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CompletionService<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            ")",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;"
        }
    .end annotation

    const-string v0, ""

    .line 247
    :cond_0
    :goto_0
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndDecrement()I

    move-result v1

    if-lez v1, :cond_4

    .line 249
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/CompletionService;->take()Ljava/util/concurrent/Future;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 251
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    if-eqz v1, :cond_0

    .line 253
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getURL()Ljava/net/URL;

    move-result-object v2

    .line 254
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result v1

    const/4 v3, 0x6

    if-eq v3, v1, :cond_1

    .line 256
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->stop(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    :cond_1
    new-instance v3, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    invoke-direct {v3, v2, v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;-><init>(Ljava/net/URL;I)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception v1

    .line 266
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 267
    sget-object v2, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ExecutionException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception v1

    .line 263
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 264
    sget-object v2, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "InterruptedException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v1, v0

    :goto_2
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public call(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 9

    const-string v0, "IOException: "

    .line 72
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    if-eqz v1, :cond_8

    .line 75
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    if-eqz v1, :cond_7

    .line 78
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPingPath:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 81
    iget-boolean v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mUseHolePunch:Z

    if-nez v1, :cond_0

    .line 82
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->stopAll()V

    .line 85
    :cond_0
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId2()Ljava/lang/String;

    move-result-object v1

    .line 86
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mPingPath:Ljava/lang/String;

    invoke-interface {p1, v2, v1, v3}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;->generateServicePinger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;

    move-result-object p1

    .line 87
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->newAsyncTaskExecutor(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 90
    :try_start_0
    new-instance v2, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v2, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 92
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->composeInternalService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    .line 95
    new-instance v4, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v4, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 97
    invoke-direct {p0, p1, v4}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->composeHostnameService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v5

    .line 100
    new-instance v6, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v6, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 102
    invoke-direct {p0, p1, v6}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->composeExternalService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v7

    .line 105
    new-instance v8, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v8, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 107
    invoke-direct {p0, p1, v8}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->composeHolePunchService(Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;Ljava/util/concurrent/CompletionService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    .line 109
    invoke-direct {p0, v2, v3}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->takeService(Ljava/util/concurrent/CompletionService;Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 132
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object v2

    .line 113
    :cond_1
    :try_start_1
    invoke-direct {p0, v4, v5}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->takeService(Ljava/util/concurrent/CompletionService;Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v2
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    .line 132
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object v2

    .line 117
    :cond_2
    :try_start_2
    invoke-direct {p0, v6, v7}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->takeService(Ljava/util/concurrent/CompletionService;Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_3

    .line 132
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object v2

    .line 121
    :cond_3
    :try_start_3
    invoke-direct {p0, v8, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->takeService(Ljava/util/concurrent/CompletionService;Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_4

    .line 132
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object p1

    .line 126
    :cond_4
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    const-string v2, "no successful internal/hostname/external ping"

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 128
    :try_start_5
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 129
    sget-object v2, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    const-string p1, ""

    :goto_0
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 132
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 135
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->mServiceId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->stop(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 132
    :goto_1
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 133
    throw p1

    .line 79
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "pingPongPath is empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "ServiceInfo == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 73
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "ServerInfo == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
