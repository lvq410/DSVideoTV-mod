.class public Lcom/synology/dsvideo/TrustAllGlideModule;
.super Lcom/bumptech/glide/module/AppGlideModule;
.source "TrustAllGlideModule.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/bumptech/glide/module/AppGlideModule;-><init>()V

    return-void
.end method


# virtual methods
.method public applyOptions(Landroid/content/Context;Lcom/bumptech/glide/GlideBuilder;)V
    .locals 0

    return-void
.end method

.method public registerComponents(Landroid/content/Context;Lcom/bumptech/glide/Glide;Lcom/bumptech/glide/Registry;)V
    .locals 3

    .line 35
    new-instance p1, Lcom/synology/sylib/syhttp3/SyHttpClient;

    invoke-direct {p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;-><init>()V

    const/4 p2, 0x1

    new-array p2, p2, [Ljavax/net/ssl/TrustManager;

    const/4 v0, 0x0

    .line 36
    invoke-static {}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    move-result-object v1

    aput-object v1, p2, v0

    :try_start_0
    const-string v0, "TLS"

    .line 38
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    .line 39
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p2, v1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 40
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setSslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 41
    new-instance p2, Lcom/synology/dsvideo/TrustAllGlideModule$1;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/TrustAllGlideModule$1;-><init>(Lcom/synology/dsvideo/TrustAllGlideModule;)V

    invoke-virtual {p1, p2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catch_1
    move-exception p2

    .line 48
    :goto_0
    invoke-virtual {p2}, Ljava/security/GeneralSecurityException;->printStackTrace()V

    :goto_1
    const-wide/16 v0, 0x1e

    .line 51
    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, p2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setConnectTimeout(JLjava/util/concurrent/TimeUnit;)V

    .line 53
    const-class p2, Lcom/bumptech/glide/load/model/GlideUrl;

    const-class v0, Ljava/io/InputStream;

    new-instance v1, Lcom/bumptech/glide/integration/okhttp3/OkHttpUrlLoader$Factory;

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/bumptech/glide/integration/okhttp3/OkHttpUrlLoader$Factory;-><init>(Lokhttp3/Call$Factory;)V

    invoke-virtual {p3, p2, v0, v1}, Lcom/bumptech/glide/Registry;->append(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)Lcom/bumptech/glide/Registry;

    return-void
.end method
