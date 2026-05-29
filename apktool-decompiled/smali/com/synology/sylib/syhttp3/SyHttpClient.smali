.class public Lcom/synology/sylib/syhttp3/SyHttpClient;
.super Ljava/lang/Object;
.source "SyHttpClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SyHttpClient"

.field private static mContext:Landroid/content/Context;


# instance fields
.field private mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

.field private mClient:Lokhttp3/OkHttpClient;

.field private mCookieHandler:Ljava/net/CookieHandler;

.field private mRelayInterceptor:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

.field private mUserAgentInterceptor:Lcom/synology/sylib/syhttp3/interceptors/UserAgentInterceptor;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 51
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    invoke-direct {p0, v0}, Lcom/synology/sylib/syhttp3/SyHttpClient;-><init>(Lokhttp3/OkHttpClient;)V

    return-void
.end method

.method public constructor <init>(Lokhttp3/OkHttpClient;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    .line 62
    new-instance p1, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

    invoke-direct {p1, p0}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;-><init>(Lcom/synology/sylib/syhttp3/SyHttpClient;)V

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mRelayInterceptor:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

    .line 63
    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->addInterceptor(Lokhttp3/Interceptor;)V

    .line 66
    new-instance p1, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-direct {p1}, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;-><init>()V

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    .line 67
    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->addNetworkInterceptor(Lokhttp3/Interceptor;)V

    .line 70
    new-instance p1, Lcom/synology/sylib/syhttp3/interceptors/UserAgentInterceptor;

    invoke-direct {p1}, Lcom/synology/sylib/syhttp3/interceptors/UserAgentInterceptor;-><init>()V

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mUserAgentInterceptor:Lcom/synology/sylib/syhttp3/interceptors/UserAgentInterceptor;

    .line 71
    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->addNetworkInterceptor(Lokhttp3/Interceptor;)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 55
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;-><init>(Lokhttp3/OkHttpClient;)V

    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 47
    sget-object v0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static setUseHolePunch(Z)V
    .locals 1

    .line 75
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->setUseHolePunch(Z)V

    return-void
.end method


# virtual methods
.method public addInterceptor(ILokhttp3/Interceptor;)V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->interceptors()Ljava/util/List;

    move-result-object v1

    .line 134
    invoke-interface {v1, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 135
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public addInterceptor(Lokhttp3/Interceptor;)V
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 127
    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 128
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public addNetworkInterceptor(ILokhttp3/Interceptor;)V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->networkInterceptors()Ljava/util/List;

    move-result-object v1

    .line 154
    invoke-interface {v1, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 155
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public addNetworkInterceptor(Lokhttp3/Interceptor;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 147
    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->addNetworkInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 148
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public cancel(Ljava/lang/Object;)V
    .locals 3

    .line 175
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Dispatcher;->queuedCalls()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lokhttp3/Call;

    .line 176
    invoke-interface {v1}, Lokhttp3/Call;->request()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 177
    invoke-interface {v1}, Lokhttp3/Call;->cancel()V

    goto :goto_0

    .line 179
    :cond_1
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Dispatcher;->runningCalls()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lokhttp3/Call;

    .line 180
    invoke-interface {v1}, Lokhttp3/Call;->request()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request;->tag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 181
    invoke-interface {v1}, Lokhttp3/Call;->cancel()V

    goto :goto_1

    :cond_3
    return-void
.end method

.method public getClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method public getCookieHandler()Ljava/net/CookieHandler;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCookieHandler:Ljava/net/CookieHandler;

    return-object v0
.end method

.method public isVerifyCertificate()Z
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mRelayInterceptor:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->isVerifyCertificate()Z

    move-result v0

    return v0
.end method

.method public isVerifyCertificateFingerprint()Z
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;->isVerifyFingerprint()Z

    move-result v0

    return v0
.end method

.method public newCall(Lokhttp3/Request;)Lokhttp3/Call;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    return-object p1
.end method

.method public removeInterceptor(Lokhttp3/Interceptor;)V
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->interceptors()Ljava/util/List;

    move-result-object v1

    .line 141
    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 142
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public removeNetworkInterceptor(Lokhttp3/Interceptor;)V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 160
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->networkInterceptors()Ljava/util/List;

    move-result-object v1

    .line 161
    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 162
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setConnectTimeout(JLjava/util/concurrent/TimeUnit;)V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setCookieHandler(Ljava/net/CookieHandler;)V
    .locals 2

    .line 117
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCookieHandler:Ljava/net/CookieHandler;

    .line 118
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lokhttp3/JavaNetCookieJar;

    invoke-direct {v1, p1}, Lokhttp3/JavaNetCookieJar;-><init>(Ljava/net/CookieHandler;)V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->cookieJar(Lokhttp3/CookieJar;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setReadTimeout(JLjava/util/concurrent/TimeUnit;)V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public setVerifyCertificate(Z)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mRelayInterceptor:Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/interceptors/RelayInterceptor;->setVerifyCertificate(Z)V

    return-void
.end method

.method public setVerifyCertificateFingerprint(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p1}, Lokhttp3/OkHttpClient;->networkInterceptors()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 93
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->addNetworkInterceptor(Lokhttp3/Interceptor;)V

    goto :goto_0

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mClient:Lokhttp3/OkHttpClient;

    invoke-virtual {p1}, Lokhttp3/OkHttpClient;->networkInterceptors()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 97
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/SyHttpClient;->mCertificateInterceptor:Lcom/synology/sylib/syhttp3/interceptors/CertificateInterceptor;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->removeNetworkInterceptor(Lokhttp3/Interceptor;)V

    :cond_1
    :goto_0
    return-void
.end method
