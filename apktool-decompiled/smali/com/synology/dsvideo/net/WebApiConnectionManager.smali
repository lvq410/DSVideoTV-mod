.class public Lcom/synology/dsvideo/net/WebApiConnectionManager;
.super Ljava/lang/Object;
.source "WebApiConnectionManager.java"


# static fields
.field private static final API:Ljava/lang/String; = "api"

.field public static final API_VERSION_6_TRUST_DEVICE:I = 0x6

.field public static final API_VERSION_OTP_ENFORCED:I = 0x5

.field public static final API_VERSION_PORTAL:I = 0x4

.field private static final COOKIE_PREF_VERSION:I = 0x1

.field private static final KEY_MIGRATE_COOKIE:Ljava/lang/String; = "common_cookie"

.field private static final METHOD:Ljava/lang/String; = "method"

.field private static final QUERY_PATH:Ljava/lang/String; = "query.cgi"

.field private static final REQUEST:Ljava/lang/String; = "request"

.field public static final SYNO_API_AUTH:Ljava/lang/String; = "SYNO.API.Auth"

.field public static final SYNO_API_ENCRYPTION:Ljava/lang/String; = "SYNO.API.Encryption"

.field public static final SYNO_API_INFO:Ljava/lang/String; = "SYNO.API.Info"

.field public static final SYNO_CORE_DESKTOP_TIMEOUT:Ljava/lang/String; = "SYNO.Core.Desktop.Timeout"

.field public static final SYNO_ENTRY_REQUEST:Ljava/lang/String; = "SYNO.Entry.Request"

.field private static final TAG:Ljava/lang/String; = "WebApiConnectionManager"

.field private static final TIMEOUT_SEC:I = 0x3c

.field private static final VERSION:Ljava/lang/String; = "version"

.field private static volatile sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private static sessionId:Ljava/lang/String;


# instance fields
.field private mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

.field private mContext:Landroid/content/Context;

.field private mLoginData:Lcom/synology/dsvideo/model/LoginData;

.field private mWebApi:Lcom/synology/dsvideo/model/WebApi;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    new-instance v0, Lcom/synology/dsvideo/model/WebApi;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/WebApi;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    const/4 v1, 0x1

    const-string v2, "query.cgi"

    const-string v3, "SYNO.API.Info"

    .line 145
    invoke-virtual {v0, v3, v1, v1, v2}, Lcom/synology/dsvideo/model/WebApi;->addApi(Ljava/lang/String;IILjava/lang/String;)V

    .line 146
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private clearData()V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/LoginData;->clearData()V

    .line 164
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->clear()V

    .line 165
    invoke-virtual {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->clearSession()V

    return-void
.end method

.method private closeSilently(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 342
    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private closeSilently(Lokhttp3/Response;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 335
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->close()V

    :cond_0
    return-void
.end method

.method private connect(Ljava/net/URL;Lokhttp3/RequestBody;)Lokhttp3/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Http response error, code:"

    .line 199
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 200
    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 201
    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 202
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 204
    :try_start_0
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHttpClient()Lcom/synology/sylib/syhttp3/SyHttpClient;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    .line 205
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result p2

    if-eqz p2, :cond_0

    return-object p1

    .line 206
    :cond_0
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    :catch_0
    new-instance p1, Ljava/net/SocketTimeoutException;

    iget-object p2, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mContext:Landroid/content/Context;

    const v0, 0x7f10007d

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static cookieMigrate(Landroid/content/Context;)V
    .locals 4

    const-string v0, "common_cookie"

    const/4 v1, 0x1

    .line 221
    invoke-static {p0, v0, v1}, Lcom/synology/sylib/syhttp3/cookieStore/CookieMigrator;->isNeedMigrate(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 224
    invoke-static {p0, v0, v2}, Lcom/synology/sylib/syhttp3/cookieStore/CookieMigrator;->getCookiePrefVersion(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "cookieStore"

    const-string v3, "synoCookieStore"

    .line 226
    invoke-static {p0, v2, v3, v1}, Lcom/synology/sylib/syhttp3/cookieStore/CookieMigrator;->migrateToCipherPrefs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 230
    invoke-static {p0, v0, v1}, Lcom/synology/sylib/syhttp3/cookieStore/CookieMigrator;->updateCookieVersion(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_1
    return-void
.end method

.method public static createNewInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 2

    .line 123
    const-class v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;

    monitor-enter v0

    .line 124
    :try_start_0
    new-instance v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;-><init>()V

    sput-object v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 125
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    sget-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object v0

    :catchall_0
    move-exception v1

    .line 125
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private createSyHttpClient()Lcom/synology/sylib/syhttp3/SyHttpClient;
    .locals 5

    .line 188
    new-instance v0, Lcom/synology/sylib/syhttp3/SyHttpClient;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/SyHttpClient;-><init>()V

    .line 189
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v2, v3, v1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setConnectTimeout(JLjava/util/concurrent/TimeUnit;)V

    .line 190
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setReadTimeout(JLjava/util/concurrent/TimeUnit;)V

    const/4 v1, 0x1

    .line 191
    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setVerifyCertificate(Z)V

    .line 192
    new-instance v2, Ljava/net/CookieManager;

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getCookieStore()Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;

    move-result-object v3

    sget-object v4, Ljava/net/CookiePolicy;->ACCEPT_ALL:Ljava/net/CookiePolicy;

    invoke-direct {v2, v3, v4}, Ljava/net/CookieManager;-><init>(Ljava/net/CookieStore;Ljava/net/CookiePolicy;)V

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setCookieHandler(Ljava/net/CookieHandler;)V

    .line 193
    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->setVerifyCertificateFingerprint(Z)V

    return-object v0
.end method

.method private doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;)",
            "Lokhttp3/Response;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p4, :cond_0

    .line 264
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 266
    :cond_0
    new-instance v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "api"

    invoke-direct {v0, v1, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 267
    new-instance v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "method"

    invoke-direct {v0, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 268
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v0, "version"

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v0, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 270
    new-instance p2, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;

    invoke-direct {p2}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;-><init>()V

    .line 271
    invoke-virtual {p2, p4}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->addAll(Ljava/util/List;)Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;

    .line 272
    invoke-direct {p0, p1, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getConnectURL(Ljava/lang/String;I)Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->build()Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->connect(Ljava/net/URL;Lokhttp3/RequestBody;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method

.method private getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/synology/dsvideo/exception/ApiNotFoundException;
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/WebApi;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object p1

    return-object p1
.end method

.method private getConnectURL(Ljava/lang/String;I)Ljava/net/URL;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/model/WebApi;->getConnectURL(Ljava/lang/String;I)Ljava/net/URL;

    move-result-object p1

    return-object p1
.end method

.method private getCookieStore()Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;
    .locals 2

    .line 215
    new-instance v0, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;

    iget-object v1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private getEncryptionData()Lcom/synology/sylib/syhttp3/util/CgiEncryption;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "SYNO.API.Encryption"

    const-string v2, "getinfo"

    const/4 v3, 0x1

    .line 413
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v0

    .line 414
    new-instance v1, Lcom/synology/dsvideo/net/WebApiConnectionManager$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$3;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 415
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$3;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 416
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 419
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/CipherData;

    .line 420
    new-instance v2, Lcom/synology/sylib/syhttp3/util/CgiEncryption;

    invoke-direct {v2}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;-><init>()V

    .line 421
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/CipherData;->getPublicKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->setPublicKeyFromB64PKCS(Ljava/lang/String;)Z

    .line 422
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/CipherData;->getCipherKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->setCipherText(Ljava/lang/String;)V

    .line 423
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/CipherData;->getCipherToken()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->setCipherToken(Ljava/lang/String;)V

    .line 424
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/CipherData;->getServerTime()I

    move-result v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v4, v3

    sub-int/2addr v1, v4

    .line 425
    invoke-virtual {v2, v1}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->setTimeBias(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 428
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v2

    .line 417
    :cond_0
    :try_start_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v1

    invoke-direct {v2, v1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 428
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 429
    throw v1
.end method

.method private getHttpClient()Lcom/synology/sylib/syhttp3/SyHttpClient;
    .locals 2

    .line 177
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    if-nez v0, :cond_1

    .line 178
    const-class v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;

    monitor-enter v0

    .line 179
    :try_start_0
    iget-object v1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    if-nez v1, :cond_0

    .line 180
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->createSyHttpClient()Lcom/synology/sylib/syhttp3/SyHttpClient;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    .line 182
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 184
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mClient:Lcom/synology/sylib/syhttp3/SyHttpClient;

    return-object v0
.end method

.method public static getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 2

    .line 132
    sget-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    if-nez v0, :cond_1

    .line 133
    const-class v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;

    monitor-enter v0

    .line 134
    :try_start_0
    sget-object v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    if-nez v1, :cond_0

    .line 135
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->createNewInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    sput-object v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 136
    sget-object v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->restoreData()V

    .line 138
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 140
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sInstance:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object v0
.end method

.method private getMaxApiVersion(Ljava/lang/String;)I
    .locals 1

    .line 281
    :try_start_0
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/WebApi;->getMaxVersion(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 283
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x1

    return p1
.end method

.method private getSessionId()Ljava/lang/String;
    .locals 4

    .line 306
    sget-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sessionId:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 309
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->getURL()Ljava/net/URL;

    move-result-object v0

    .line 310
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 311
    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 312
    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 314
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_3

    .line 318
    invoke-virtual {v0}, Ljava/net/URL;->toURI()Ljava/net/URI;

    move-result-object v0

    .line 319
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getCookieStore()Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;

    move-result-object v1

    .line 320
    invoke-virtual {v1, v0}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->get(Ljava/net/URI;)Ljava/util/List;

    move-result-object v0

    .line 321
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/HttpCookie;

    .line 322
    invoke-virtual {v1}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 323
    invoke-virtual {v1}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sessionId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 328
    sget-object v1, Lcom/synology/dsvideo/net/WebApiConnectionManager;->TAG:Ljava/lang/String;

    const-string v2, "getSessionId"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    const-string v0, ""

    return-object v0
.end method

.method private getTVShowEpisodes(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 763
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 764
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "offset"

    const-string v3, "0"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 765
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "limit"

    const-string v3, "1000"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 766
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "sort_by"

    const-string v3, "title"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 767
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "sort_direction"

    const-string v3, "asc"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 769
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "library_id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 770
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "tvshow_id"

    invoke-direct {v1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "watched_ratio"

    const-string v1, "file"

    .line 771
    filled-new-array {p2, v1}, [Ljava/lang/String;

    move-result-object p2

    .line 772
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v2, "additional"

    invoke-direct {v1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 773
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 774
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/FilterData;->createVersion2FilterParams()Ljava/util/List;

    move-result-object p1

    .line 775
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.TVShowEpisode"

    const-string v1, "list"

    const/4 v2, 0x2

    .line 780
    invoke-direct {p0, p2, v1, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 781
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$13;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$13;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 782
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$13;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 783
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 786
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    const-string v0, "tvshow_episode"

    invoke-static {p2, v0}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 788
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 784
    :cond_1
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {v0, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 788
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 789
    throw p2
.end method

.method private getURL()Ljava/net/URL;
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method private getVideoInfoApi1(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 687
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 688
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 690
    invoke-static/range {p2 .. p2}, Lcom/synology/dsvideo/net/VideoStationAPI;->getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 693
    new-instance v4, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v5, "id"

    move-object/from16 v6, p1

    invoke-direct {v4, v5, v6}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v6, "extra"

    const-string v7, "summary"

    const-string v8, "file"

    const-string v9, "actor"

    const-string v10, "writer"

    const-string v11, "director"

    const-string v12, "genre"

    const-string v13, "collection"

    const-string v14, "watched_ratio"

    const-string v15, "conversion_produced"

    .line 694
    filled-new-array/range {v6 .. v15}, [Ljava/lang/String;

    move-result-object v4

    .line 696
    new-instance v5, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v6, "additional"

    invoke-virtual {v0, v4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v6, v0}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    :try_start_0
    const-string v0, "getinfo"

    const/4 v5, 0x2

    .line 700
    invoke-direct {v1, v3, v0, v5, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v4

    .line 701
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$11;

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$11;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 702
    invoke-virtual {v4}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$11;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 703
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 706
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    move-object/from16 v2, p2

    invoke-static {v0, v2}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 708
    invoke-direct {v1, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 704
    :cond_0
    :try_start_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v2, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 708
    invoke-direct {v1, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 709
    throw v0
.end method

.method private getVideoInfoApi2(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    .line 713
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 714
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 716
    invoke-static/range {p2 .. p2}, Lcom/synology/dsvideo/net/VideoStation2API;->getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    new-array v6, v5, [I

    .line 718
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x0

    aput v7, v6, v8

    .line 719
    new-instance v7, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v8, "id"

    invoke-virtual {v2, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v8, v6}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 721
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    const-string v6, "tvshow"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "summary"

    const-string v8, "additional"

    if-nez v6, :cond_3

    const-string v6, "tv_record"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v9, "parental_control"

    const-string v10, "SYNO.VideoStation2.ParentalControl"

    if-nez v6, :cond_1

    const-string v11, "extra"

    const-string v12, "summary"

    const-string v13, "file"

    const-string v14, "actor"

    const-string v15, "writer"

    const-string v16, "director"

    const-string v17, "genre"

    const-string v18, "collection"

    const-string v19, "watched_ratio"

    const-string v20, "conversion_produced"

    .line 735
    filled-new-array/range {v11 .. v20}, [Ljava/lang/String;

    move-result-object v6

    .line 737
    invoke-static {v10, v5}, Lcom/synology/dsvideo/Utils;->isSupportedWebAPI(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 738
    invoke-static {v6, v9}, Lorg/apache/commons/lang3/ArrayUtils;->add([Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    .line 740
    :cond_0
    new-instance v7, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v2, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v8, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v6, "watched_ratio"

    const-string v11, "conversion_produced"

    const-string v12, "file"

    const-string v13, "collection"

    .line 727
    filled-new-array {v7, v12, v13, v6, v11}, [Ljava/lang/String;

    move-result-object v6

    .line 729
    invoke-static {v10, v5}, Lcom/synology/dsvideo/Utils;->isSupportedWebAPI(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 730
    invoke-static {v6, v9}, Lorg/apache/commons/lang3/ArrayUtils;->add([Ljava/lang/Object;Ljava/lang/Object;)[Ljava/lang/Object;

    .line 732
    :cond_2
    new-instance v7, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v2, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v8, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 723
    :cond_3
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v6

    .line 724
    new-instance v7, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v2, v6}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v8, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 v2, 0x0

    :try_start_0
    const-string v6, "getinfo"

    .line 746
    invoke-direct {v1, v4, v6, v5, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v2

    .line 747
    new-instance v3, Lcom/synology/dsvideo/net/WebApiConnectionManager$12;

    invoke-direct {v3, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$12;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 748
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/net/WebApiConnectionManager$12;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 749
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 752
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    invoke-static {v3, v0}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 754
    invoke-direct {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 750
    :cond_4
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result v3

    invoke-direct {v0, v3}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 754
    invoke-direct {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 755
    throw v0
.end method

.method private getVideoStationInfo()Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.Info"

    const-string v2, "getinfo"

    const/4 v3, 0x1

    .line 495
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v0

    .line 496
    new-instance v1, Lcom/synology/dsvideo/net/WebApiConnectionManager$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$5;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 497
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$5;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 498
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 501
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;

    .line 502
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->isSupportAppletvOS()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 505
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->isManager()Z

    move-result v2

    invoke-static {v2}, Lcom/synology/dsvideo/GeneralConfig;->setIsManager(Z)V

    .line 506
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->isSupportRemux()Z

    move-result v2

    invoke-static {v2}, Lcom/synology/dsvideo/GeneralConfig;->setSupportRemux(Z)V

    .line 507
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->isSupportTranscode()Z

    move-result v2

    invoke-static {v2}, Lcom/synology/dsvideo/GeneralConfig;->setSupportTranscode(Z)V

    .line 508
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;->isSubtitleSearchEnabled()Z

    move-result v2

    invoke-static {v2}, Lcom/synology/dsvideo/GeneralConfig;->setEnableSearchSub(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v1

    .line 503
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1

    .line 499
    :cond_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v1

    invoke-direct {v2, v1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 511
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 512
    throw v1
.end method

.method private loginDSM(Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/LoginVo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getEncryptionData()Lcom/synology/sylib/syhttp3/util/CgiEncryption;

    move-result-object v0

    .line 435
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 436
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    iget-object v3, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/LoginData;->getAccount()Ljava/lang/String;

    move-result-object v3

    const-string v4, "account"

    invoke-direct {v2, v4, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 437
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    iget-object v3, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/LoginData;->getPassword()Ljava/lang/String;

    move-result-object v3

    const-string v4, "passwd"

    invoke-direct {v2, v4, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 438
    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/util/CgiEncryption;->encryptFromParamList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 439
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "session"

    const-string v3, "VideoStation"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 440
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 441
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "client_time"

    invoke-direct {v2, v3, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "SYNO.API.Auth"

    .line 443
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getMaxApiVersion(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x6

    if-lt v2, v3, :cond_0

    const/4 v4, 0x6

    goto :goto_0

    :cond_0
    const/4 v4, 0x5

    if-lt v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x4

    if-lt v2, v4, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x1

    .line 454
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 455
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v5, "otp_code"

    invoke-direct {v2, v5, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-lt v4, v3, :cond_3

    if-eqz p2, :cond_3

    .line 457
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "enable_device_token"

    const-string v2, "yes"

    invoke-direct {p1, p2, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-lt v4, v3, :cond_4

    .line 462
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/sylib/util/TrustDeviceHelper;->getInstance(Landroid/content/Context;)Lcom/synology/sylib/util/TrustDeviceHelper;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/LoginData;->getHost()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/LoginData;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Lcom/synology/sylib/util/TrustDeviceHelper;->getDeviceId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 463
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 464
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "device_id"

    invoke-direct {p2, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - DS video"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "device_name"

    invoke-direct {p1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "login"

    .line 471
    invoke-direct {p0, v1, p2, v4, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 472
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$4;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$4;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 473
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$4;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 475
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 479
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/LoginVo;

    if-eqz p2, :cond_5

    .line 481
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/LoginVo;->getDID()Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 483
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/util/TrustDeviceHelper;->getInstance(Landroid/content/Context;)Lcom/synology/sylib/util/TrustDeviceHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/LoginData;->getHost()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/LoginData;->getAccount()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/synology/sylib/util/TrustDeviceHelper;->addDeviceId(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 488
    :cond_5
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 476
    :cond_6
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {v0, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 488
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 489
    throw p2
.end method

.method private openStreamApi1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 979
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "SYNO.VideoStation.Streaming"

    const/4 v2, 0x3

    .line 982
    invoke-static {v1, v2}, Lcom/synology/dsvideo/Utils;->isSupportedWebAPI(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x3

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 984
    :goto_0
    new-instance v4, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v5, "id"

    invoke-direct {v4, v5, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "accept_format"

    if-eqz p2, :cond_1

    .line 986
    new-instance v4, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v4, p1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 988
    :cond_1
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "raw, mp4, ts, hls, hls_remux, dash, webm"

    invoke-direct {p2, p1, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eqz p3, :cond_2

    .line 991
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "profile"

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz p4, :cond_3

    .line 994
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "audio_id"

    invoke-direct {p1, p2, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-ne v3, v2, :cond_4

    .line 997
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "force_open_vte"

    invoke-static {p5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 999
    :cond_4
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isAc3PassThrough()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1000
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "audio_format"

    const-string p3, "ac3_copy"

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "open"

    .line 1005
    invoke-direct {p0, v1, p2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1006
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$22;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$22;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1007
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$22;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;

    .line 1008
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;->getSuccess()Z

    move-result p3

    if-nez p3, :cond_7

    .line 1009
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/model/vo/SubErrorsVo;

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/SubErrorsVo;->getSubCode()Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;

    move-result-object p3

    if-eqz p3, :cond_6

    .line 1010
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/SubErrorsVo;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/SubErrorsVo;->getSubCode()Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3

    .line 1012
    :cond_6
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/SubErrorsVo;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/SubErrorsVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3

    .line 1015
    :cond_7
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseSubErrorsVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1017
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    :catchall_0
    move-exception p2

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1018
    throw p2
.end method

.method private openStreamApi2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1023
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-string v1, "SYNO.VideoStation2.Streaming"

    .line 1026
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "hls"

    .line 1027
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ac3_copy"

    if-eqz v3, :cond_2

    .line 1028
    new-instance v3, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;

    invoke-direct {v3}, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;-><init>()V

    .line 1029
    invoke-virtual {v3, p3}, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->setProfile(Ljava/lang/String;)V

    if-eqz p4, :cond_0

    .line 1031
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {v3, p3}, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->setAudioTrack(I)V

    .line 1033
    :cond_0
    invoke-virtual {v3, p5}, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->setForceOpenVte(Z)V

    .line 1034
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isAc3PassThrough()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1035
    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->setAudioFormat(Ljava/lang/String;)V

    .line 1037
    :cond_1
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v0, v3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p2, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string p3, "hls_remux"

    .line 1038
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    .line 1039
    new-instance p3, Lcom/synology/dsvideo/model/vo/prarms/HlsRemuxParam;

    invoke-direct {p3}, Lcom/synology/dsvideo/model/vo/prarms/HlsRemuxParam;-><init>()V

    if-eqz p4, :cond_3

    .line 1041
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-virtual {p3, p4}, Lcom/synology/dsvideo/model/vo/prarms/HlsRemuxParam;->setAudioTrack(I)V

    .line 1043
    :cond_3
    invoke-static {}, Lcom/synology/dsvideo/Utils;->isAc3PassThrough()Z

    move-result p4

    if-eqz p4, :cond_4

    .line 1044
    invoke-virtual {p3, v4}, Lcom/synology/dsvideo/model/vo/prarms/HlsRemuxParam;->setAudioFormat(Ljava/lang/String;)V

    .line 1046
    :cond_4
    new-instance p4, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p4, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1048
    :cond_5
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "raw"

    const-string p4, "{}"

    invoke-direct {p2, p3, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1050
    :goto_0
    new-instance p2, Lcom/synology/dsvideo/model/vo/prarms/FileParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p2, p1}, Lcom/synology/dsvideo/model/vo/prarms/FileParam;-><init>(I)V

    .line 1051
    invoke-virtual {v0, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1052
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "file"

    invoke-direct {p2, p3, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1053
    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->hasPinCode()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1054
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\""

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/synology/dsvideo/PinCodeManager;->getPinCode()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "pin"

    invoke-direct {p1, p3, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "open"

    const/4 p3, 0x1

    .line 1059
    invoke-direct {p0, v1, p2, p3, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1060
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$23;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$23;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1061
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$23;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1062
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_7

    .line 1065
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1067
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 1063
    :cond_7
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 1067
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1068
    throw p2
.end method

.method private queryAll()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 375
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 376
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "all"

    const-string v3, "query"

    invoke-direct {v1, v3, v2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "api"

    const-string v4, "SYNO.API.Info"

    invoke-direct {v1, v2, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 378
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "method"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "version"

    invoke-direct {v1, v5, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 380
    new-instance v1, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;-><init>()V

    .line 381
    invoke-virtual {v1, v0}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->addAll(Ljava/util/List;)Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;

    const/4 v0, 0x0

    .line 384
    :try_start_0
    invoke-direct {p0, v4, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getConnectURL(Ljava/lang/String;I)Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->build()Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->connect(Ljava/net/URL;Lokhttp3/RequestBody;)Lokhttp3/Response;

    move-result-object v0

    .line 385
    new-instance v1, Lcom/synology/dsvideo/net/WebApiConnectionManager$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$1;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 386
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$1;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 387
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 390
    iget-object v2, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-virtual {v2, v1}, Lcom/synology/dsvideo/model/WebApi;->addAll(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 392
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 388
    :cond_0
    :try_start_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v1

    invoke-direct {v2, v1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 392
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 393
    throw v1
.end method

.method private restoreData()V
    .locals 1

    .line 157
    new-instance v0, Lcom/synology/dsvideo/model/LoginData;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/LoginData;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    .line 158
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/LoginData;->restoreData()V

    .line 159
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->readFromFile()V

    return-void
.end method

.method private storeData()V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/LoginData;->storeData()V

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->saveToFile()V

    return-void
.end method

.method private testSession()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "SYNO.Core.Desktop.Timeout"

    const-string v2, "check"

    const/4 v3, 0x1

    .line 399
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v0

    .line 400
    new-instance v1, Lcom/synology/dsvideo/net/WebApiConnectionManager$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$2;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 401
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$2;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 402
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 406
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 403
    :cond_0
    :try_start_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v1

    invoke-direct {v2, v1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    .line 406
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 407
    throw v1
.end method


# virtual methods
.method public clearSession()V
    .locals 1

    const/4 v0, 0x0

    .line 169
    sput-object v0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->sessionId:Ljava/lang/String;

    return-void
.end method

.method public closeStream(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1072
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1073
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getStreamId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1074
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "format"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getFormat()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.Streaming"

    const-string v2, "close"

    const/4 v3, 0x1

    .line 1078
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1079
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$24;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$24;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1080
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$24;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1081
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 1085
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 1082
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1085
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1086
    throw v0
.end method

.method public collectionAddVideo(Lcom/synology/dsvideo/model/vo/Collection;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1090
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1091
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1092
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1093
    new-instance v2, Lcom/synology/dsvideo/model/vo/CollectionVideo;

    invoke-direct {v2, p2, p3}, Lcom/synology/dsvideo/model/vo/CollectionVideo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1094
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p3, Lcom/google/gson/Gson;

    invoke-direct {p3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p3, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "video_collections"

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "SYNO.VideoStation.Collection"

    const-string v1, "addvideo"

    const/4 v2, 0x2

    .line 1098
    invoke-direct {p0, p3, v1, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p2

    .line 1099
    new-instance p3, Lcom/synology/dsvideo/net/WebApiConnectionManager$25;

    invoke-direct {p3, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$25;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1100
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$25;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1101
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1104
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p3

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/synology/dsvideo/CacheManager;->removeCollectionVideoListCache(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1106
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 1102
    :cond_0
    :try_start_1
    new-instance p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p3

    invoke-direct {p1, p3}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 1106
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1107
    throw p1
.end method

.method public collectionDeleteVideo(Lcom/synology/dsvideo/model/vo/Collection;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1112
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1113
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1114
    new-instance v2, Lcom/synology/dsvideo/model/vo/CollectionVideo;

    invoke-direct {v2, p2, p3}, Lcom/synology/dsvideo/model/vo/CollectionVideo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1115
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p3, Lcom/google/gson/Gson;

    invoke-direct {p3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p3, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "video_collections"

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "SYNO.VideoStation.Collection"

    const-string v1, "deletevideo"

    const/4 v2, 0x2

    .line 1119
    invoke-direct {p0, p3, v1, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p2

    .line 1120
    new-instance p3, Lcom/synology/dsvideo/net/WebApiConnectionManager$26;

    invoke-direct {p3, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$26;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1121
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$26;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1122
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1125
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p3

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/synology/dsvideo/CacheManager;->removeCollectionVideoListCache(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1127
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 1123
    :cond_0
    :try_start_1
    new-instance p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p3

    invoke-direct {p1, p3}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 1127
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1128
    throw p1
.end method

.method public downloadSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1151
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1152
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "plugin_id"

    invoke-direct {p1, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1153
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "download_id"

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.Subtitle"

    const-string p3, "download"

    const/4 v1, 0x3

    .line 1157
    invoke-direct {p0, p2, p3, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1158
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$28;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$28;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1159
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$28;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1160
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 1163
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1165
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 1161
    :cond_0
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 1165
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1166
    throw p2
.end method

.method public downloadSubtitle(Ljava/lang/String;)Lcom/synology/dsvideo/player/Subtitle;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Http response error, code:"

    .line 1188
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 1189
    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 1190
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p1

    .line 1191
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    const/4 v1, 0x0

    .line 1195
    :try_start_0
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getHttpClient()Lcom/synology/sylib/syhttp3/SyHttpClient;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/synology/sylib/syhttp3/SyHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1196
    :try_start_1
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1199
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v1

    .line 1200
    invoke-static {v1}, Lcom/synology/dsvideo/player/SrtParser;->parse(Ljava/io/InputStream;)Lcom/synology/dsvideo/player/Subtitle;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1202
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Ljava/io/Closeable;)V

    .line 1203
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 1197
    :cond_0
    :try_start_2
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v1

    .line 1202
    :goto_0
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Ljava/io/Closeable;)V

    .line 1203
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1204
    throw v0
.end method

.method public getApi(Ljava/lang/String;I)Lcom/synology/dsvideo/model/API;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/model/WebApi;->getApi(Ljava/lang/String;I)Lcom/synology/dsvideo/model/API;

    move-result-object p1

    return-object p1
.end method

.method public getAudioTracks(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/AudioTrackVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 874
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 875
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.AudioTrack"

    const-string v2, "list"

    const/4 v3, 0x1

    .line 879
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 880
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$17;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$17;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 881
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$17;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 882
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 885
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/AudioTrackVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 887
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 883
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 887
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 888
    throw v0
.end method

.method public getAutoDLSubtitleUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "SYNO.VideoStation.Subtitle"

    .line 1433
    :try_start_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object v1

    .line 1435
    invoke-virtual {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRealURL()Ljava/net/URL;

    move-result-object v2

    .line 1436
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s/webapi/%s?api=%s&version=4&method=discover&_sid=%s&id=%s"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    .line 1437
    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v5, v2

    const/4 v1, 0x2

    aput-object v0, v5, v1

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSessionId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v5, v1

    const/4 v0, 0x4

    aput-object p1, v5, v0

    .line 1436
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1439
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getBackDropUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "SYNO.VideoStation.Backdrop"

    .line 1389
    :try_start_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object v1

    .line 1391
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getURL()Ljava/net/URL;

    move-result-object v2

    .line 1392
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s/webapi/%s?api=%s&version=1&method=get&_sid=\"%s\"&mapper_id=%s"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    .line 1393
    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v5, v2

    const/4 v1, 0x2

    aput-object v0, v5, v1

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSessionId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v5, v1

    const/4 v0, 0x4

    aput-object p1, v5, v0

    .line 1392
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getCollectionVideos(Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 817
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 818
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 819
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "offset"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 820
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "limit"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 821
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "sort_by"

    const-string p3, "title"

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 822
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "sort_direction"

    const-string p3, "asc"

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "watched_ratio"

    const-string p2, "file"

    .line 823
    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 824
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p3, Lcom/google/gson/Gson;

    invoke-direct {p3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p3, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "additional"

    invoke-direct {p2, p3, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.Collection"

    const-string p3, "video_list"

    const/4 v1, 0x2

    .line 828
    invoke-direct {p0, p2, p3, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 829
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$15;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$15;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 830
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$15;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 831
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 834
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    const-string p3, ""

    invoke-static {p2, p3}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 836
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 832
    :cond_0
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 836
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 837
    throw p2
.end method

.method public getCollections(ZII)Lcom/synology/dsvideo/model/vo/CollectionListVo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 793
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 794
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "offset"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 795
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "limit"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 796
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "sort_by"

    const-string v1, "title"

    invoke-direct {p2, p3, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 797
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "sort_direction"

    const-string v1, "asc"

    invoke-direct {p2, p3, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_0

    .line 799
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const/4 p2, 0x4

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "preview_video"

    invoke-direct {p1, p3, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.Collection"

    const-string p3, "list"

    const/4 v1, 0x2

    .line 804
    invoke-direct {p0, p2, p3, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 805
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$14;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$14;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 806
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$14;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 807
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 810
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/CollectionListVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 812
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 808
    :cond_1
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 812
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 813
    throw p2
.end method

.method public getFolderContent(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/FolderItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 629
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 630
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 631
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "library_id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 633
    :cond_0
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "offset"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {v1, v2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "limit"

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, v1, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p4, "sort_by"

    const-string v1, "title"

    invoke-direct {p3, p4, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 636
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p4, "sort_direction"

    const-string v1, "asc"

    invoke-direct {p3, p4, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p4, "id"

    invoke-direct {p3, p4, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 638
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "type"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "watched_ratio"

    .line 639
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    .line 640
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p4, Lcom/google/gson/Gson;

    invoke-direct {p4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p4, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "additional"

    invoke-direct {p3, p4, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const/4 p3, 0x4

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, "preview_video"

    invoke-direct {p2, p4, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "SYNO.VideoStation.Folder"

    const-string p4, "list"

    const/4 v1, 0x2

    .line 645
    invoke-direct {p0, p3, p4, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p2

    .line 646
    new-instance p3, Lcom/synology/dsvideo/net/WebApiConnectionManager$9;

    invoke-direct {p3, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$9;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 647
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p4

    invoke-virtual {p4}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/synology/dsvideo/net/WebApiConnectionManager$9;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 648
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p4

    if-eqz p4, :cond_2

    const-string p4, "tvshow"

    .line 651
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const-string p1, "tvshow_episode"

    goto :goto_0

    .line 652
    :cond_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object p1

    .line 653
    :goto_0
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/model/vo/FolderContentVo;

    invoke-static {p3, p1}, Lcom/synology/dsvideo/model/FolderItems;->createFromFolderContent(Lcom/synology/dsvideo/model/vo/FolderContentVo;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItems;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 655
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p1

    .line 649
    :cond_2
    :try_start_1
    new-instance p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p3

    invoke-direct {p1, p3}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 655
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 656
    throw p1
.end method

.method public getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 660
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 661
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "policy"

    const-string v3, "recently_added"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "SYNO.VideoStation.AcrossLibrary"

    const-string v3, "list_library"

    const/4 v4, 0x1

    .line 665
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v1

    .line 666
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$10;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$10;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 667
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager$10;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 668
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 671
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/LibraryListVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 673
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 669
    :cond_0
    :try_start_1
    new-instance v2, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v2, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 673
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 674
    throw v0
.end method

.method public getHomePageVideos(Lcom/synology/dsvideo/model/vo/Library;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    # [MOD] 根据主页排序设置选择 category
    invoke-static {}, Lcom/synology/dsvideo/GeneralConfig;->getHomePageSort()Ljava/lang/String;
    move-result-object v0

    .line 600
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1
.end method

.method public getHomeVideoTimeline(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/TimelineVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1355
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "library_id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation2.HomeVideo"

    const-string v2, "time_line"

    const/4 v3, 0x2

    .line 1359
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1360
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$36;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$36;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1361
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$36;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1362
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1365
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/TimelineVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1367
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 1363
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1367
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1368
    throw v0
.end method

.method public getLibraryList(I)Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.Library"

    const-string v2, "list"

    .line 530
    invoke-direct {p0, v1, v2, p1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v0

    .line 531
    new-instance p1, Lcom/synology/dsvideo/net/WebApiConnectionManager$6;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$6;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 532
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$6;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 533
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 536
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/LibraryListVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 538
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p1

    .line 534
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p1

    invoke-direct {v1, p1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 538
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 539
    throw p1
.end method

.method public getLoginData()Lcom/synology/dsvideo/model/LoginData;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    return-object v0
.end method

.method public getMetaDatas(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/MetadataV2Vo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "year"

    .line 842
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "desc"

    goto :goto_0

    :cond_0
    const-string v0, "asc"

    .line 845
    :goto_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tvshow"

    .line 846
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v1, "tvshow_episode"

    .line 849
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 850
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 851
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "library_id"

    invoke-direct {v3, v5, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 853
    :cond_2
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "type"

    invoke-direct {v3, v4, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 854
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "category"

    invoke-direct {v1, v3, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 855
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "sort_by"

    invoke-direct {v1, v3, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 856
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "sort_direction"

    invoke-direct {v1, v3, v0}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 857
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p1

    invoke-static {v2, p2, p1}, Lcom/synology/dsvideo/model/FilterData;->addMetadataParams(Ljava/util/List;Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData;)V

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.Metadata"

    const-string v0, "list"

    const/4 v1, 0x2

    .line 861
    invoke-direct {p0, p2, v0, v1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 862
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$16;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$16;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 863
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$16;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 864
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 867
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/MetadataV2Vo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 869
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 865
    :cond_3
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {v0, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 869
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 870
    throw p2
.end method

.method public getPlaybackSetting(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1270
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation2.File"

    const-string v2, "get_playback_setting"

    const/4 v3, 0x2

    .line 1274
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1275
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$32;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$32;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1276
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$32;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1277
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1280
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1282
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 1278
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1282
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1283
    throw v0
.end method

.method public getPosterUri(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const-string v0, "SYNO.VideoStation.Poster"

    .line 1374
    :try_start_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getMaxApiVersion(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-lt v1, v3, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 1375
    :goto_0
    invoke-virtual {p0, v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getApi(Ljava/lang/String;I)Lcom/synology/dsvideo/model/API;

    move-result-object v4

    .line 1377
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getURL()Ljava/net/URL;

    move-result-object v5

    .line 1378
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%s/webapi/%s?api=%s&version=%d&method=getimage&_sid=%s&id=%s&type=%s"

    const/4 v8, 0x7

    new-array v8, v8, [Ljava/lang/Object;

    .line 1379
    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x0

    aput-object v5, v8, v9

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v8, v2

    aput-object v0, v8, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v8, v1

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSessionId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v8, v1

    const/4 v0, 0x5

    aput-object p1, v8, v0

    const/4 p1, 0x6

    aput-object p2, v8, p1

    .line 1378
    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1381
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getRealURL()Ljava/net/URL;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/WebApi;->getRealURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getRecordingGroupVideos(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1238
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "library_id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const-string p3, "group_channel"

    .line 1241
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string p3, "title"

    if-eqz p2, :cond_0

    const-string p2, "channel_name"

    goto :goto_0

    :cond_0
    move-object p2, p3

    .line 1246
    :goto_0
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v3, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, p2, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1247
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "offset"

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p2, v1, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1248
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p4, "limit"

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p5

    invoke-direct {p2, p4, p5}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1249
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p4, "sort_by"

    invoke-direct {p2, p4, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1250
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "sort_direction"

    const-string p4, "asc"

    invoke-direct {p2, p3, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "watched_ratio"

    .line 1251
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    .line 1252
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p4, Lcom/google/gson/Gson;

    invoke-direct {p4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p4, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "additional"

    invoke-direct {p3, p4, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "SYNO.VideoStation2.TVRecording"

    const-string p4, "list"

    .line 1256
    invoke-direct {p0, p3, p4, p1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p2

    .line 1257
    new-instance p1, Lcom/synology/dsvideo/net/WebApiConnectionManager$31;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$31;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1258
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$31;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1259
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1262
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    const-string p3, "tv_record"

    invoke-static {p1, p3}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1264
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p1

    .line 1260
    :cond_1
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result p1

    invoke-direct {p3, p1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 1264
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1265
    throw p1
.end method

.method public getRecordingGroups(Ljava/lang/String;II)Lcom/synology/dsvideo/model/GroupItems;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1209
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "offset"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1210
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "limit"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1211
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "sort_by"

    const-string v1, "title"

    invoke-direct {p2, p3, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1212
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "sort_direction"

    const-string v1, "asc"

    invoke-direct {p2, p3, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1213
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const/4 p3, 0x4

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string v1, "preview_video"

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "group_channel"

    .line 1216
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "list_channel"

    goto :goto_0

    :cond_0
    const-string p2, "list_program"

    :goto_0
    const/4 p3, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation2.TVRecording"

    const/4 v2, 0x1

    .line 1224
    invoke-direct {p0, v1, p2, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p3

    .line 1225
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$30;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$30;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1226
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$30;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1227
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1230
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/GroupListVo;

    const-string v0, "tv_record"

    invoke-static {p2, p1, v0}, Lcom/synology/dsvideo/model/GroupItems;->createFromGroupListVo(Lcom/synology/dsvideo/model/vo/GroupListVo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItems;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1232
    invoke-direct {p0, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p1

    .line 1228
    :cond_1
    :try_start_1
    new-instance p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 1232
    invoke-direct {p0, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1233
    throw p1
.end method

.method public getRelatedMovies(Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 604
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 605
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "policy"

    const-string v3, "tmdb_similar"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 606
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "offset"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 608
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p2, "limit"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.AcrossLibrary"

    const-string p3, "list_movie"

    const/4 v1, 0x1

    .line 612
    invoke-direct {p0, p2, p3, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 613
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$8;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$8;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 614
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$8;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 615
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 618
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    const-string p3, "movie"

    invoke-static {p2, p3}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 620
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 616
    :cond_0
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 620
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 621
    throw p2
.end method

.method public getRelatedVideos(Ljava/lang/String;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 625
    new-instance v0, Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {v0, p1, p2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "recently_added"

    invoke-virtual {p0, v0, p1, p3, p4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1
.end method

.method public getStreamUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "SYNO.VideoStation.Streaming"

    .line 1403
    :try_start_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object v1

    .line 1404
    invoke-virtual {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRealURL()Ljava/net/URL;

    move-result-object v2

    .line 1405
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s/webapi/%s?api=%s&version=1&method=stream&id=%s&format=%s&_sid=%s"

    const/4 v5, 0x6

    new-array v5, v5, [Ljava/lang/Object;

    .line 1406
    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v5, v2

    const/4 v1, 0x2

    aput-object v0, v5, v1

    const/4 v0, 0x3

    aput-object p1, v5, v0

    const/4 p1, 0x4

    aput-object p2, v5, p1

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSessionId()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v5, p2

    .line 1405
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1408
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getSubtitleOffset(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1313
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 1314
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1315
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "subtitle_id"

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1316
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v0, "file_id"

    invoke-direct {p1, v0, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation2.Subtitle"

    const-string v0, "get_offset"

    const/4 v2, 0x2

    .line 1320
    invoke-direct {p0, p2, v0, v2, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1321
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$34;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$34;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1322
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$34;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1323
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1326
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/prarms/SubtitleOffsetVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1328
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p2

    .line 1324
    :cond_0
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result p2

    invoke-direct {v0, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 1328
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1329
    throw p2
.end method

.method public getSubtitleUrlV2(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    const-string v0, "SYNO.VideoStation.Subtitle"

    .line 1416
    :try_start_0
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getApi(Ljava/lang/String;)Lcom/synology/dsvideo/model/API;

    move-result-object v1

    .line 1418
    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1420
    invoke-virtual {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getRealURL()Ljava/net/URL;

    move-result-object v2

    .line 1421
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s/webapi/%s?api=%s&version=2&method=get&_sid=%s&id=%s&preview=%s&subtitle_id=%s"

    const/4 v5, 0x7

    new-array v5, v5, [Ljava/lang/Object;

    .line 1422
    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/API;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v5, v2

    const/4 v1, 0x2

    aput-object v0, v5, v1

    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getSessionId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v5, v1

    const/4 v0, 0x4

    aput-object p1, v5, v0

    .line 1423
    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x5

    aput-object p1, v5, p3

    const/4 p1, 0x6

    aput-object p2, v5, p1

    .line 1421
    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1425
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getSubtitles(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 892
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 893
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.Subtitle"

    const-string v2, "list"

    const/4 v3, 0x2

    .line 897
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 898
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$18;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$18;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 899
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$18;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 900
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 903
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 905
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 901
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 905
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 906
    throw v0
.end method

.method public getTVShowEpisodes(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 759
    new-instance v0, Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getTVShowEpisodes(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1
.end method

.method public getTrackInfo(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/TrackInfoVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1171
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation2.File"

    const-string v2, "get_track_info"

    const/4 v3, 0x1

    .line 1175
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1176
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$29;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$29;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1177
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$29;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1178
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1181
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/TrackInfoVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1183
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 1179
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeApi2Vo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1183
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1184
    throw v0
.end method

.method public getVideoInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "SYNO.VideoStation2.Movie"

    const/4 v1, 0x1

    .line 678
    invoke-static {v0, v1}, Lcom/synology/dsvideo/Utils;->isSupportedWebAPI(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 680
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoInfoApi2(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1

    .line 682
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoInfoApi1(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1
.end method

.method public getVideoList(Lcom/synology/dsvideo/model/vo/Library;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "all"

    .line 543
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1

    return-object p1
.end method

.method public getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 549
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "recently_watched"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_1
    const-string v1, "recently_release"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "recently_added"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    const-string p2, "desc"

    const-string v1, "sort_direction"

    const-string v5, "sort_by"

    packed-switch v4, :pswitch_data_0

    .line 563
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v4, "Preference"

    invoke-virtual {p2, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v3, "sort_type"

    const-string v4, "title"

    .line 564
    invoke-interface {p2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "sort_order"

    const-string v6, "asc"

    .line 565
    invoke-interface {p2, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 566
    new-instance v4, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v4, v5, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 567
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v3, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 559
    :pswitch_0
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "watched"

    invoke-direct {v3, v5, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 560
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v3, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 551
    :pswitch_1
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "date"

    invoke-direct {v3, v5, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 552
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v3, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 555
    :pswitch_2
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "added"

    invoke-direct {v3, v5, v4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 556
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-direct {v3, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 570
    :goto_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 571
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "library_id"

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p2, v1, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 574
    :cond_3
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 575
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FilterData;->createVersion2FilterParams()Ljava/util/List;

    move-result-object p2

    .line 576
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 578
    :cond_4
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "offset"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 579
    new-instance p2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, "limit"

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p2, "watched_ratio"

    .line 580
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    .line 581
    new-instance p3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance p4, Lcom/google/gson/Gson;

    invoke-direct {p4}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p4, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string p4, "additional"

    invoke-direct {p3, p4, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 583
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/synology/dsvideo/net/VideoStationAPI;->getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    :try_start_0
    const-string p4, "list"

    .line 587
    invoke-direct {p0, p2, p4, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p3

    .line 588
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$7;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$7;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 589
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p4

    invoke-virtual {p4}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/synology/dsvideo/net/WebApiConnectionManager$7;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 590
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p4

    if-eqz p4, :cond_5

    .line 593
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/VideoListV2Vo;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/synology/dsvideo/model/VideoItems;->createFromVideoListV2Vo(Lcom/synology/dsvideo/model/vo/VideoListV2Vo;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 595
    invoke-direct {p0, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object p1

    .line 591
    :cond_5
    :try_start_1
    new-instance p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 595
    invoke-direct {p0, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 596
    throw p1

    :sswitch_data_0
    .sparse-switch
        0x866ef29 -> :sswitch_2
        0xfd74ff0 -> :sswitch_1
        0x11f30197 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getWatchStatus(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/WatchStatusVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 910
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 911
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.WatchStatus"

    const-string v2, "getinfo"

    const/4 v3, 0x1

    .line 915
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 916
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$19;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$19;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 917
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$19;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 919
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 922
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/WatchStatusVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 924
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 920
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 924
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 925
    throw v0
.end method

.method public login(Lcom/synology/dsvideo/model/LoginData;ZLjava/lang/String;Z)Lcom/synology/dsvideo/model/vo/LoginVo;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    iput-object p1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mLoginData:Lcom/synology/dsvideo/model/LoginData;

    .line 353
    iget-object v0, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager;->mWebApi:Lcom/synology/dsvideo/model/WebApi;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/LoginData;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/WebApi;->setURL(Ljava/net/URL;)V

    .line 355
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->queryAll()V

    if-eqz p2, :cond_0

    .line 359
    :try_start_0
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->testSession()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    goto :goto_0

    .line 361
    :catch_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->clearSession()V

    .line 362
    invoke-direct {p0, p3, p4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->loginDSM(Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/LoginVo;

    move-result-object p1

    goto :goto_0

    .line 365
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getCookieStore()Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/cookieStore/CipherPersistentCookieStore;->removeAll()Z

    .line 366
    invoke-direct {p0, p3, p4}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->loginDSM(Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/LoginVo;

    move-result-object p1

    .line 369
    :goto_0
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->storeData()V

    .line 370
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoStationInfo()Lcom/synology/dsvideo/model/vo/VideoStationInfoVo;

    return-object p1
.end method

.method public logout()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 516
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 517
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "session"

    const-string v3, "VideoStation"

    invoke-direct {v1, v2, v3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "SYNO.API.Auth"

    const-string v3, "logout"

    const/4 v4, 0x1

    .line 520
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object v1

    .line 521
    invoke-direct {p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->clearData()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 523
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    :catchall_0
    move-exception v0

    invoke-direct {p0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 524
    throw v0
.end method

.method public openStream(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "SYNO.VideoStation2.Streaming"

    const/4 v1, 0x1

    .line 969
    invoke-static {v0, v1}, Lcom/synology/dsvideo/Utils;->isSupportedWebAPI(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 971
    invoke-direct/range {p0 .. p5}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->openStreamApi2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    move-result-object p1

    return-object p1

    .line 973
    :cond_0
    invoke-direct/range {p0 .. p5}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->openStreamApi1(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    move-result-object p1

    return-object p1
.end method

.method public savePlaybackSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1287
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 1288
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1289
    new-instance v2, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v3, "id"

    invoke-direct {v2, v3, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1290
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1291
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "audio_track"

    invoke-direct {p1, v2, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1293
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string p2, "subtitle_id"

    if-nez p1, :cond_1

    .line 1294
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1296
    :cond_1
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string p3, ""

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation2.File"

    const-string p3, "set_playback_setting"

    const/4 v0, 0x2

    .line 1301
    invoke-direct {p0, p2, p3, v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1302
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$33;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$33;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1303
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$33;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1304
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_2

    .line 1308
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 1305
    :cond_2
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 1308
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1309
    throw p2
.end method

.method public searchSubtitle(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1133
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "SYNO.VideoStation.Subtitle"

    const-string v2, "search"

    const/4 v3, 0x3

    .line 1137
    invoke-direct {p0, v1, v2, v3, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1138
    new-instance v0, Lcom/synology/dsvideo/net/WebApiConnectionManager$27;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$27;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1139
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/net/WebApiConnectionManager$27;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 1140
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1143
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1145
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-object v0

    .line 1141
    :cond_0
    :try_start_1
    new-instance v1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 1145
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1146
    throw v0
.end method

.method public setIsWatched(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 947
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 949
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-direct {p1, v2, v1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 950
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "watched"

    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, v1, p3}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 952
    invoke-static {p2}, Lcom/synology/dsvideo/net/VideoStationAPI;->getApiNameByVideoType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "set_watched"

    const/4 v1, 0x2

    .line 956
    invoke-direct {p0, p1, p3, v1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p2

    .line 957
    new-instance p1, Lcom/synology/dsvideo/net/WebApiConnectionManager$21;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$21;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 958
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$21;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 959
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_0

    .line 963
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 960
    :cond_0
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p1

    invoke-direct {p3, p1}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 963
    invoke-direct {p0, p2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 964
    throw p1
.end method

.method public setSubtitleOffset(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1333
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "offset = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "offset"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 1335
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1336
    new-instance v3, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v4, "subtitle_id"

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v4, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1337
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v0, "file_id"

    invoke-direct {p1, v0, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1338
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation2.Subtitle"

    const-string p3, "set_offset"

    const/4 p4, 0x2

    .line 1342
    invoke-direct {p0, p2, p3, p4, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 1343
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$35;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$35;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 1344
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/net/WebApiConnectionManager$35;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;

    .line 1345
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getSuccess()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_0

    .line 1349
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 1346
    :cond_0
    :try_start_1
    new-instance p3, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseApiV2Vo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 1349
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 1350
    throw p2
.end method

.method public setWatchStatus(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 929
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 930
    new-instance v1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v2, "id"

    invoke-direct {v1, v2, p1}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 931
    new-instance p1, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    const-string v1, "position"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    :try_start_0
    const-string p2, "SYNO.VideoStation.WatchStatus"

    const-string v1, "setinfo"

    const/4 v2, 0x1

    .line 935
    invoke-direct {p0, p2, v1, v2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->doWebApiQuery(Ljava/lang/String;Ljava/lang/String;ILjava/util/List;)Lokhttp3/Response;

    move-result-object p1

    .line 936
    new-instance p2, Lcom/synology/dsvideo/net/WebApiConnectionManager$20;

    invoke-direct {p2, p0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$20;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V

    .line 937
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->charStream()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager$20;->parse(Ljava/io/Reader;)Lcom/synology/dsvideo/model/vo/AbsBaseVo;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/model/vo/BaseVo;

    .line 938
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getSuccess()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 942
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    return-void

    .line 939
    :cond_0
    :try_start_1
    new-instance v0, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/BaseVo;->getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;->getCode()I

    move-result p2

    invoke-direct {v0, p2}, Lcom/synology/dsvideo/exception/WebApiException;-><init>(I)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p2

    .line 942
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->closeSilently(Lokhttp3/Response;)V

    .line 943
    throw p2
.end method
