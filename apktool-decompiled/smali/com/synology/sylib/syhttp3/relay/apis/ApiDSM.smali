.class public Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;
.super Ljava/lang/Object;
.source "ApiDSM.java"


# static fields
.field private static final GET_SERVER_INFO:Ljava/lang/String; = "get_server_info"

.field private static final SZ_COMMAND:Ljava/lang/String; = "command"

.field private static final SZ_CONNECT_ID:Ljava/lang/String; = "id"

.field private static final SZ_SERVER_ID:Ljava/lang/String; = "serverID"

.field private static final SZ_VERSION:Ljava/lang/String; = "version"

.field private static final TAG:Ljava/lang/String; = "ApiDSM"

.field private static final VERSION:I = 0x1


# instance fields
.field private mGson:Lcom/google/gson/Gson;

.field private mHttpClient:Lokhttp3/OkHttpClient;

.field private mRelayServers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mServerId:Ljava/lang/String;

.field private mServiceId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 58
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mGson:Lcom/google/gson/Gson;

    :try_start_0
    const-string v0, "TLS"

    .line 61
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    .line 63
    invoke-static {}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 64
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 65
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 66
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Lokhttp3/internal/tls/OkHostnameVerifier;->INSTANCE:Lokhttp3/internal/tls/OkHostnameVerifier;

    .line 67
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 72
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->TAG:Ljava/lang/String;

    const-string v2, "KeyManagementException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v0

    .line 70
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->TAG:Ljava/lang/String;

    const-string v2, "NoSuchAlgorithmException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    :goto_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1e

    .line 76
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 77
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 78
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServerId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServiceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Lcom/google/gson/Gson;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mGson:Lcom/google/gson/Gson;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Lokhttp3/OkHttpClient;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mHttpClient:Lokhttp3/OkHttpClient;

    return-object p0
.end method


# virtual methods
.method public call()Landroid/util/Pair;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ""

    .line 94
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mRelayServers:Ljava/util/List;

    if-eqz v1, :cond_7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_7

    .line 97
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServerId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 100
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServiceId:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 104
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->TAG:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mRelayServers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->newFixedThreadPool(Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 106
    :try_start_0
    new-instance v2, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v2, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 107
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mRelayServers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 108
    new-instance v5, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;

    invoke-direct {v5, p0, v4}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;-><init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;Ljava/lang/String;)V

    .line 136
    invoke-interface {v2, v5}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 140
    :goto_1
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mRelayServers:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge v3, v4, :cond_4

    .line 142
    :try_start_1
    invoke-interface {v2}, Ljava/util/concurrent/CompletionService;->take()Ljava/util/concurrent/Future;

    move-result-object v4

    .line 143
    invoke-interface {v4}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    if-eqz v4, :cond_3

    .line 144
    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v5, :cond_3

    .line 146
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 160
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object v4

    :catch_0
    move-exception v4

    .line 153
    :try_start_2
    invoke-virtual {v4}, Ljava/util/concurrent/ExecutionException;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 154
    sget-object v5, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ExecutionException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    move-object v4, v0

    :goto_2
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :catch_1
    move-exception v4

    .line 150
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 151
    sget-object v5, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "InterruptedException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_2

    goto :goto_3

    :cond_2
    move-object v4, v0

    :goto_3
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 160
    :cond_4
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 161
    throw v0

    .line 101
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "serviceId is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "serverId is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "relayServers is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setRelayServers(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mRelayServers:Ljava/util/List;

    return-void
.end method

.method public setServerId(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServerId:Ljava/lang/String;

    return-void
.end method

.method public setServiceId(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->mServiceId:Ljava/lang/String;

    return-void
.end method
