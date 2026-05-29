.class public Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;
.super Ljava/lang/Object;
.source "DefaultServicePingBuilder.java"

# interfaces
.implements Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;


# static fields
.field private static final CONNECT_TIMEOUT:I = 0x5

.field private static final HOLE_PUNCH_IDLE_TIMEOUT:I = 0x258

.field private static final HOLE_PUNCH_TIMEOUT:I = 0x1388

.field private static final READ_TIMEOUT:I = 0x5

.field private static final TAG:Ljava/lang/String; = "DefaultServicePingBuilder"


# instance fields
.field private mGson:Lcom/google/gson/Gson;

.field private mHttpClient:Lokhttp3/OkHttpClient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 36
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mGson:Lcom/google/gson/Gson;

    :try_start_0
    const-string v0, "TLS"

    .line 39
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    .line 41
    invoke-static {}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 42
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 43
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 44
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder$1;

    invoke-direct {v1, p0}, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder$1;-><init>(Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;)V

    .line 45
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 55
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->TAG:Ljava/lang/String;

    const-string v2, "KeyManagementException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v0

    .line 53
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->TAG:Ljava/lang/String;

    const-string v2, "NoSuchAlgorithmException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    :goto_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    .line 59
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 60
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;

    return-void
.end method


# virtual methods
.method public generateServicePinger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;
    .locals 7

    .line 66
    new-instance v6, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mHttpClient:Lokhttp3/OkHttpClient;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;->mGson:Lcom/google/gson/Gson;

    move-object v0, v6

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;-><init>(Lokhttp3/OkHttpClient;Lcom/google/gson/Gson;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v6
.end method
