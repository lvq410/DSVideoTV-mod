.class public Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;
.super Ljava/lang/Object;
.source "ApiRelayServers.java"


# static fields
.field private static final GET_SERVER_INFO:Ljava/lang/String; = "get_server_info"

.field private static final GET_SITE_LIST:Ljava/lang/String; = "get_site_list"

.field private static final SZ_COMMAND:Ljava/lang/String; = "command"

.field private static final SZ_SERVER_ID:Ljava/lang/String; = "serverID"

.field private static final SZ_SERVICE_ID:Ljava/lang/String; = "id"

.field private static final SZ_VERSION:Ljava/lang/String; = "version"

.field private static final TAG:Ljava/lang/String; = "ApiRelayServers"

.field private static final VERSION:I = 0x1


# instance fields
.field private final mChina:Z

.field private mHttpClient:Lokhttp3/OkHttpClient;

.field private final mServerId:Ljava/lang/String;

.field private final mServiceId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 49
    iput-boolean p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mChina:Z

    :try_start_0
    const-string p3, "TLS"

    .line 52
    invoke-static {p3}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object p3

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    .line 54
    invoke-static {}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 55
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p3, v2, v0, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 56
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 57
    invoke-virtual {p3}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p3

    invoke-virtual {v0, p3}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p3

    sget-object v0, Lokhttp3/internal/tls/OkHostnameVerifier;->INSTANCE:Lokhttp3/internal/tls/OkHostnameVerifier;

    .line 58
    invoke-virtual {p3, v0}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p3

    .line 59
    invoke-virtual {p3}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 64
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->TAG:Ljava/lang/String;

    const-string v1, "KeyManagementException: "

    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p3

    .line 62
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->TAG:Ljava/lang/String;

    const-string v1, "NoSuchAlgorithmException: "

    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 67
    :goto_0
    iget-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p3}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object p3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    .line 68
    invoke-virtual {p3, v1, v2, v0}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 69
    invoke-virtual {p3, v1, v2, v0}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p3

    .line 70
    invoke-virtual {p3}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p3

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 72
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mServerId:Ljava/lang/String;

    .line 73
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mServiceId:Ljava/lang/String;

    return-void
.end method

.method private getGlobalUrl()Ljava/lang/String;
    .locals 2

    .line 98
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mChina:Z

    if-eqz v0, :cond_0

    const-string v0, "https://global.quickconnect.cn"

    goto :goto_0

    :cond_0
    const-string v0, "https://global.quickconnect.to"

    :goto_0
    const-string v1, "/Serv.php"

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    const/4 v1, 0x1

    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    const-string v1, "command"

    const-string v2, "get_server_info"

    .line 79
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "serverID"

    .line 80
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mServerId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "id"

    .line 81
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mServiceId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 83
    invoke-static {v1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Lcom/google/gson/JsonElement;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {v1, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 84
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 85
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->getGlobalUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 86
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 88
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 89
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    .line 90
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mServerId:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->parseServerInfo(Ljava/lang/String;Ljava/io/InputStream;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    move-result-object v0

    return-object v0
.end method

.method public isCallChinaSite()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->mChina:Z

    return v0
.end method
