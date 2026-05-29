.class public Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;
.super Ljava/lang/Object;
.source "RelayResolveManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RelayResolveManager"

.field private static sInstance:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;


# instance fields
.field private mCallbaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;",
            ">;"
        }
    .end annotation
.end field

.field private mGson:Lcom/google/gson/Gson;

.field private mHttpClient:Lokhttp3/OkHttpClient;

.field private mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

.field private mResolvedHostMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    .line 71
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayManager;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    .line 72
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 73
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mGson:Lcom/google/gson/Gson;

    .line 75
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getObservablePunchIdleTimeout()Lio/reactivex/Observable;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Lio/reactivex/Observable;->onTerminateDetach()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;

    invoke-direct {v1, p0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$1;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;)V

    new-instance v2, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$2;

    invoke-direct {v2, p0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$2;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;)V

    .line 77
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->onPunchTimeout(Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Z
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->pingConnection(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->quickConnect(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p0

    return-object p0
.end method

.method private checkRecordProtocol(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 2

    .line 246
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eq v0, p3, :cond_0

    .line 250
    invoke-static {p1, p3}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->newRelayRecord(Ljava/lang/String;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public static getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;
    .locals 2

    .line 60
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    if-nez v0, :cond_1

    .line 61
    const-class v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    monitor-enter v0

    .line 62
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    if-nez v1, :cond_0

    .line 63
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;-><init>()V

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    .line 65
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 67
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    return-object v0
.end method

.method private newCallable(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Ljava/util/concurrent/Callable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            "Z)",
            "Ljava/util/concurrent/Callable<",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            ">;"
        }
    .end annotation

    .line 149
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$3;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;ZLjava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    return-object v0
.end method

.method private onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 2

    if-eqz p3, :cond_0

    .line 295
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    .line 296
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/URL;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 297
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    .line 301
    invoke-interface {v1, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;->onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 2

    .line 287
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    .line 289
    invoke-interface {v1, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;->onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onPunchTimeout(Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;)V
    .locals 2

    .line 306
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->getServerID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->getServiceID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;->getPort()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;

    .line 311
    invoke-interface {v1, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;->onPunchTimeout(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private pingConnection(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Z
    .locals 12

    const-string p1, ""

    .line 169
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 174
    :cond_0
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealPingPongPath()Ljava/lang/String;

    move-result-object v2

    .line 175
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    .line 180
    :cond_1
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v3}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v3

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x5

    .line 181
    invoke-virtual {v3, v5, v6, v4}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v3

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 182
    invoke-virtual {v3, v5, v6, v4}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v3

    .line 183
    invoke-virtual {v3}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v3

    iput-object v3, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 185
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v3

    .line 186
    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_8

    aget-object v6, v3, v5

    .line 188
    :try_start_0
    new-instance v7, Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v10

    invoke-direct {v7, v8, v9, v10, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 189
    new-instance v8, Lokhttp3/Request$Builder;

    invoke-direct {v8}, Lokhttp3/Request$Builder;-><init>()V

    .line 190
    invoke-virtual {v8, v7}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object v7

    .line 191
    invoke-virtual {v7}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v7

    .line 192
    iget-object v8, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v8, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v7

    invoke-interface {v7}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v7

    .line 193
    invoke-virtual {v7}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v7
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v8, 0x0

    :try_start_1
    const-string v9, "webdav_http"

    .line 196
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_4

    const-string v9, "webdavs_https"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 201
    :cond_2
    new-instance v6, Lcom/google/gson/stream/JsonReader;

    new-instance v9, Ljava/io/InputStreamReader;

    const-string v11, "UTF-8"

    invoke-direct {v9, v7, v11}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v6, v9}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 202
    :try_start_2
    iget-object v7, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mGson:Lcom/google/gson/Gson;

    const-class v8, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;

    invoke-virtual {v7, v6, v8}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/stream/JsonReader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;

    .line 204
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId2()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isValidPingPong(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v7, :cond_3

    .line 209
    :try_start_3
    invoke-virtual {v6}, Lcom/google/gson/stream/JsonReader;->close()V

    return v10

    :cond_3
    invoke-virtual {v6}, Lcom/google/gson/stream/JsonReader;->close()V

    goto :goto_5

    :catchall_0
    move-exception v7

    move-object v8, v6

    goto :goto_2

    :cond_4
    :goto_1
    return v10

    :catchall_1
    move-exception v7

    :goto_2
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/google/gson/stream/JsonReader;->close()V

    .line 211
    :cond_5
    throw v7
    :try_end_3
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v6

    .line 216
    invoke-virtual {v6}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    .line 217
    sget-object v7, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "pingConnection failed: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v6, :cond_6

    goto :goto_3

    :cond_6
    move-object v6, p1

    :goto_3
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    :catch_1
    move-exception v6

    .line 213
    invoke-virtual {v6}, Ljava/net/MalformedURLException;->getMessage()Ljava/lang/String;

    move-result-object v6

    .line 214
    sget-object v7, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "MalformedURLException: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    move-object v6, p1

    :goto_4
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_8
    return v1
.end method

.method private quickConnect(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 6

    const-string v0, "new address: "

    const-string v1, "old address: "

    .line 225
    :try_start_0
    invoke-static {p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->clone(Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v2

    .line 226
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mRelayManager:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-virtual {v3, p1}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->fetchRealURL(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v3

    .line 227
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    invoke-static {v3}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->setRelayRecord(Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    .line 234
    invoke-direct {p0, p1, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->onConnectivityChanged(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    move-exception v0

    .line 237
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 238
    sget-object v2, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "quickConnect failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    invoke-direct {p0, v0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->onConnectFail(Ljava/io/IOException;Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method declared-synchronized checkQuickConnect(Z)V
    .locals 8

    monitor-enter p0

    .line 99
    :try_start_0
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayExecutors;->newAsyncTaskExecutor(Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 101
    :try_start_1
    new-instance v1, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v1, v0}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 104
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getAllRelayRecords()Ljava/util/Map;

    move-result-object v2

    .line 105
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 106
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 107
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    .line 109
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    .line 144
    :try_start_2
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 113
    monitor-exit p0

    return-void

    .line 115
    :cond_2
    :try_start_3
    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getPingPongPaths()[Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_3

    goto :goto_0

    .line 120
    :cond_3
    invoke-direct {p0, v5, v4, p1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->newCallable(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Ljava/util/concurrent/Callable;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    goto :goto_0

    .line 123
    :cond_4
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p1, :cond_7

    .line 127
    :try_start_4
    invoke-interface {v1}, Ljava/util/concurrent/CompletionService;->take()Ljava/util/concurrent/Future;

    move-result-object v3

    .line 128
    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    if-eqz v3, :cond_6

    .line 130
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v4

    .line 131
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v3

    .line 132
    sget-object v5, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "resolved serviceId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", realURL: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v3

    .line 138
    :try_start_5
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    const-string v5, "ExecutionException: "

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :catch_1
    move-exception v3

    .line 135
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 136
    sget-object v4, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "InterruptedException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    const-string v3, ""

    :goto_2
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_6
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 144
    :cond_7
    :try_start_6
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 146
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 144
    :try_start_7
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 145
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public clearAllResolvedResult()V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearResolvedResult(Ljava/lang/String;)V
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getResolvedRecord(Ljava/lang/String;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 2

    .line 258
    monitor-enter p0

    .line 259
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 260
    invoke-virtual {p0, v0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->checkQuickConnect(Z)V

    .line 261
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    if-nez v0, :cond_0

    .line 264
    invoke-static {p1, p2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->newRelayRecord(Ljava/lang/String;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p2

    goto :goto_0

    .line 266
    :cond_0
    invoke-direct {p0, p1, v0, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->checkRecordProtocol(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p2

    .line 268
    :goto_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 271
    :cond_1
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    .line 272
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-direct {p0, p1, v0, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->checkRecordProtocol(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/RelayRecord;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 275
    iget-object p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mResolvedHostMap:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    return-object p1

    :catchall_0
    move-exception p1

    .line 274
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public registerCallback(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterCallback(Lcom/synology/sylib/syhttp3/relay/RelayResolveManager$Callback;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->mCallbaks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
