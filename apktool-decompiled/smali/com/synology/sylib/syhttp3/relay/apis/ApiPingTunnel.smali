.class public Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;
.super Ljava/lang/Object;
.source "ApiPingTunnel.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ApiPingTunnel"


# instance fields
.field private final mPingPongPath:Ljava/lang/String;

.field private final mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

.field private final mServiceId:Ljava/lang/String;

.field private final mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    .line 35
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    .line 36
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceId:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mPingPongPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public call(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 10

    const-string v0, ""

    const-string v1, "ExecutionException: "

    const-string v2, "InterruptedException: "

    const-string v3, "IOException: "

    .line 41
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    if-eqz v4, :cond_6

    .line 44
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceId:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 47
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mPingPongPath:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 51
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId2()Ljava/lang/String;

    move-result-object v4

    .line 52
    iget-object v5, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceId:Ljava/lang/String;

    iget-object v6, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mPingPongPath:Ljava/lang/String;

    invoke-interface {p1, v5, v4, v6}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;->generateServicePinger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;

    move-result-object p1

    .line 54
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->TAG:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->newFixedThreadPool(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    .line 56
    :try_start_0
    new-instance v5, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v5, v4}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 59
    iget-object v6, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceId:Ljava/lang/String;

    invoke-static {v6}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 60
    iget-object v7, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v7}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayAddress()Ljava/lang/String;

    move-result-object v7

    .line 61
    iget-object v8, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-virtual {v8}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayPort()I

    move-result v8

    const/4 v9, 0x7

    .line 62
    invoke-interface {p1, v6, v7, v8, v9}, Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;->ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;

    move-result-object p1

    .line 63
    invoke-interface {v5, p1}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    :try_start_1
    invoke-interface {v5}, Ljava/util/concurrent/CompletionService;->take()Ljava/util/concurrent/Future;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 68
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    if-eqz p1, :cond_2

    .line 70
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getURL()Ljava/net/URL;

    move-result-object v5

    .line 71
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result p1

    .line 73
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 74
    new-instance v6, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    invoke-direct {v6, v5, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;-><init>(Ljava/net/URL;I)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object v6

    :catch_0
    move-exception p1

    .line 81
    :try_start_2
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 82
    sget-object v2, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :catch_1
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 79
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_2
    :goto_2
    new-instance p1, Ljava/io/IOException;

    const-string v1, "no successful tunnel ping"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    .line 86
    :try_start_3
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 87
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    move-object v0, p1

    :cond_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 90
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 p1, 0x0

    return-object p1

    :goto_3
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 91
    throw p1

    .line 48
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "pingPongPath is empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 45
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "serviceId is empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 42
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "serviceInfo == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
