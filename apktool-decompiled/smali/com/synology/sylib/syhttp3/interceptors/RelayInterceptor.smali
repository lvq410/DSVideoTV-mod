.class public Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;
.super Ljava/lang/Object;
.source "RelayInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# static fields
.field public static final SYNO_REQUEST_HOST:Ljava/lang/String; = "SYNO-REQUEST-HOST"

.field private static final TAG:Ljava/lang/String; = "RelayInterceptor"


# instance fields
.field private final mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

.field private mCurrentHost:Ljava/lang/String;

.field private final mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

.field private final mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

.field private mVerifyCertificate:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/synology/sylib/syhttp3/SyHttpClient;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mVerifyCertificate:Z

    .line 43
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    .line 46
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    .line 47
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    return-void
.end method

.method private geContext()Landroid/content/Context;
    .locals 1

    .line 95
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private updateCurrentHost(Ljava/lang/String;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mCurrentHost:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 102
    :cond_0
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mCurrentHost:Ljava/lang/String;

    const/4 p1, 0x1

    .line 103
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getInstance(Z)Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mCurrentHost:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->setCurrentHost(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 104
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getInstance(Z)Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mCurrentHost:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->setCurrentHost(Ljava/lang/String;)V

    return-void
.end method

.method private verifyCertificate(Z)V
    .locals 5

    const-string v0, ""

    :try_start_0
    const-string v1, "TLS"

    .line 109
    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 110
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->getInstance(Z)Lcom/synology/sylib/syhttp3/VerifyCertsManager;

    move-result-object v2

    const/4 v3, 0x1

    .line 111
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/synology/sylib/syhttp3/VerifyCertsManager;->setIsLegalCertificate(Ljava/lang/Boolean;)V

    new-array v3, v3, [Ljavax/net/ssl/TrustManager;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    .line 114
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    if-eqz p1, :cond_0

    .line 117
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    new-instance v2, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;

    invoke-direct {v2}, Lorg/apache/http/conn/ssl/StrictHostnameVerifier;-><init>()V

    invoke-virtual {p1, v2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    goto :goto_0

    .line 119
    :cond_0
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    new-instance v2, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor$1;

    invoke-direct {v2, p0}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor$1;-><init>(Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;)V

    invoke-virtual {p1, v2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 128
    :goto_0
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 133
    invoke-virtual {p1}, Ljava/security/KeyManagementException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 134
    sget-object v1, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "KeyManagementException: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    move-object v0, p1

    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catch_1
    move-exception p1

    .line 130
    invoke-virtual {p1}, Ljava/security/NoSuchAlgorithmException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 131
    sget-object v1, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NoSuchAlgorithmException: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_2

    move-object v0, p1

    :cond_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->url()Ljava/net/URL;

    move-result-object v1

    .line 64
    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 65
    invoke-static {v2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 66
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->geContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 71
    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    const-string v4, "https"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    .line 72
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mRelayResolveManager:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    invoke-virtual {v4, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getResolvedRecord(Ljava/lang/String;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v3

    .line 73
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v4

    if-nez v4, :cond_0

    .line 74
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-virtual {v3, v2}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->fetchRealURL(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v3

    .line 77
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getConnectivity()I

    move-result v4

    const/4 v5, 0x7

    if-ne v4, v5, :cond_0

    const/4 v4, 0x0

    .line 78
    invoke-direct {p0, v4}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->verifyCertificate(Z)V

    .line 82
    :cond_0
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v3

    .line 83
    new-instance v4, Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v6

    .line 84
    invoke-virtual {v3}, Ljava/net/URL;->getPort()I

    move-result v3

    invoke-virtual {v1}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v5, v6, v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 85
    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v0

    const-string v1, "SYNO-REQUEST-HOST"

    .line 86
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v4}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    goto :goto_0

    .line 67
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "geContext() == null, call SyHttpClient.setContext(Context) first"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_2
    :goto_0
    invoke-direct {p0, v2}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->updateCurrentHost(Ljava/lang/String;)V

    .line 91
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method public isVerifyCertificate()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mVerifyCertificate:Z

    return v0
.end method

.method public setVerifyCertificate(Z)V
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->mVerifyCertificate:Z

    .line 56
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->verifyCertificate(Z)V

    return-void
.end method
