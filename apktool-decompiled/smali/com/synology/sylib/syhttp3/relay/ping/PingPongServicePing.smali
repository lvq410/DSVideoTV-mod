.class public Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;
.super Ljava/lang/Object;
.source "PingPongServicePing.java"

# interfaces
.implements Lcom/synology/sylib/syhttp3/relay/ping/ServicePing;


# instance fields
.field private mGson:Lcom/google/gson/Gson;

.field private mHttpClient:Lokhttp3/OkHttpClient;

.field private mPingPath:Ljava/lang/String;

.field private mServerId2:Ljava/lang/String;

.field private mServiceId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lokhttp3/OkHttpClient;Lcom/google/gson/Gson;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 34
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mGson:Lcom/google/gson/Gson;

    .line 36
    iput-object p5, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mPingPath:Ljava/lang/String;

    .line 37
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mServiceId:Ljava/lang/String;

    .line 38
    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mServerId2:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;Ljava/net/URL;I)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->getRealURL(Ljava/net/URL;I)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p0

    return-object p0
.end method

.method private getRealURL(Ljava/net/URL;I)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 64
    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 65
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->tag(Ljava/lang/Object;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 67
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    :try_start_0
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mServiceId:Ljava/lang/String;

    const-string v3, "webdav_http"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v3, ""

    if-nez v2, :cond_2

    :try_start_1
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mServiceId:Ljava/lang/String;

    const-string v4, "webdavs_https"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 75
    :cond_0
    new-instance v2, Lcom/google/gson/stream/JsonReader;

    new-instance v4, Ljava/io/InputStreamReader;

    const-string v5, "UTF-8"

    invoke-direct {v4, v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v4}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 76
    :try_start_2
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mGson:Lcom/google/gson/Gson;

    const-class v4, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;

    invoke-virtual {v0, v2, v4}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/stream/JsonReader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;

    .line 78
    iget-object v4, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mServerId2:Ljava/lang/String;

    invoke-static {v4, v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isValidPingPong(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 79
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    move-result p1

    invoke-direct {v0, v1, v4, p1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    new-instance p1, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    invoke-direct {p1, v0, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResult;-><init>(Ljava/net/URL;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    invoke-virtual {v2}, Lcom/google/gson/stream/JsonReader;->close()V

    return-object p1

    :cond_1
    invoke-virtual {v2}, Lcom/google/gson/stream/JsonReader;->close()V

    return-object v1

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_1

    .line 72
    :cond_2
    :goto_0
    :try_start_3
    new-instance v0, Ljava/net/URL;

    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    move-result p1

    invoke-direct {v0, v2, v4, p1, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 73
    new-instance p1, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    invoke-direct {p1, v0, p2}, Lcom/synology/sylib/syhttp3/relay/RelayResult;-><init>(Ljava/net/URL;I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-object p1

    :catchall_1
    move-exception p1

    :goto_1
    if-eqz v1, :cond_3

    .line 85
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V

    .line 87
    :cond_3
    throw p1
.end method

.method private newCallable(Ljava/net/URL;I)Ljava/util/concurrent/Callable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/net/URL;",
            "I)",
            "Ljava/util/concurrent/Callable<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing$1;-><init>(Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;Ljava/net/URL;I)V

    return-object v0
.end method


# virtual methods
.method public ping(Ljava/lang/String;Ljava/lang/String;II)Ljava/util/concurrent/Callable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/concurrent/Callable<",
            "Lcom/synology/sylib/syhttp3/relay/RelayResult;",
            ">;"
        }
    .end annotation

    .line 44
    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->mPingPath:Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 45
    invoke-direct {p0, v0, p4}, Lcom/synology/sylib/syhttp3/relay/ping/PingPongServicePing;->newCallable(Ljava/net/URL;I)Ljava/util/concurrent/Callable;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 48
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
