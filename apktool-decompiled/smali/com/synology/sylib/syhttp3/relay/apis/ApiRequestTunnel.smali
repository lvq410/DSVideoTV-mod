.class public Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;
.super Ljava/lang/Object;
.source "ApiRequestTunnel.java"


# static fields
.field private static final REQUEST_TUNNEL:Ljava/lang/String; = "request_tunnel"

.field private static final SZ_COMMAND:Ljava/lang/String; = "command"

.field private static final SZ_LOCATION:Ljava/lang/String; = "location"

.field private static final SZ_PLATFORM:Ljava/lang/String; = "platform"

.field private static final SZ_SERVER_ID:Ljava/lang/String; = "serverID"

.field private static final SZ_SERVICE_ID:Ljava/lang/String; = "id"

.field private static final SZ_VERSION:Ljava/lang/String; = "version"

.field private static final TAG:Ljava/lang/String; = "ApiRequestTunnel"

.field private static final VERSION:I = 0x1


# instance fields
.field private mGson:Lcom/google/gson/Gson;

.field private mHttpClient:Lokhttp3/OkHttpClient;

.field private final mLocation:Ljava/lang/String;

.field private final mRelayServer:Ljava/lang/String;

.field private final mServerId:Ljava/lang/String;

.field private final mServiceId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 72
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mGson:Lcom/google/gson/Gson;

    :try_start_0
    const-string v0, "TLS"

    .line 75
    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljavax/net/ssl/TrustManager;

    .line 77
    invoke-static {}, Lcom/synology/sylib/syhttp3/TrustAllCertsManager;->getInstance()Lcom/synology/sylib/syhttp3/TrustAllCertsManager;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 78
    new-instance v2, Ljava/security/SecureRandom;

    invoke-direct {v2}, Ljava/security/SecureRandom;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 79
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 80
    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Lokhttp3/internal/tls/OkHostnameVerifier;->INSTANCE:Lokhttp3/internal/tls/OkHostnameVerifier;

    .line 81
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/KeyManagementException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 86
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->TAG:Ljava/lang/String;

    const-string v2, "KeyManagementException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception v0

    .line 84
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->TAG:Ljava/lang/String;

    const-string v2, "NoSuchAlgorithmException: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    :goto_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1e

    .line 90
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 91
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;

    .line 94
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mRelayServer:Ljava/lang/String;

    .line 95
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServerId:Ljava/lang/String;

    .line 96
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServiceId:Ljava/lang/String;

    .line 97
    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mLocation:Ljava/lang/String;

    return-void
.end method

.method private parse(Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_a

    .line 160
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->getErrno()I

    move-result v0

    if-nez v0, :cond_9

    .line 163
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->getServer()Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 167
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->getService()Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 172
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;-><init>()V

    .line 173
    new-instance v2, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-direct {v2}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;-><init>()V

    .line 174
    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServerId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setServerId(Ljava/lang/String;)V

    .line 175
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getServerID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setServerId2(Ljava/lang/String;)V

    .line 176
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getDDNS()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setDDNS(Ljava/lang/String;)V

    .line 177
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getGateway()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setGateway(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getExternal()Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 180
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;->getIP()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setExternalIP(Ljava/lang/String;)V

    .line 182
    :cond_0
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getUDPPunchPort()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setUDPPunchPort(I)V

    .line 183
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getTCPPunchPort()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setTCPPunchPort(I)V

    .line 185
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getInterface()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 187
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 188
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;

    .line 189
    new-instance v6, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;

    invoke-direct {v6}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;-><init>()V

    .line 190
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getIP()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setIP(Ljava/lang/String;)V

    .line 191
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getMask()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setMask(Ljava/lang/String;)V

    .line 192
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setName(Ljava/lang/String;)V

    .line 194
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getIPv6()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 196
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;

    .line 198
    invoke-virtual {v8}, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/net/Inet6Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v8

    check-cast v8, Ljava/net/Inet6Address;

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 200
    :cond_1
    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setIPv6s(Ljava/util/List;)V

    .line 202
    :cond_2
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 204
    :cond_3
    invoke-virtual {v2, v4}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setInterfaceInfos(Ljava/util/List;)V

    .line 207
    :cond_4
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getIPv6Tunnel()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 209
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 210
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;

    .line 211
    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/net/Inet6Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    check-cast v4, Ljava/net/Inet6Address;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 213
    :cond_5
    invoke-virtual {v2, v3}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setIPv6Tunnels(Ljava/util/List;)V

    .line 215
    :cond_6
    invoke-virtual {v1, v2}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setServerInfo(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;)V

    .line 217
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;-><init>()V

    .line 218
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setId(Ljava/lang/String;)V

    .line 219
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getPort()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setPort(I)V

    .line 220
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getExtPort()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setExtPort(I)V

    .line 221
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayIP()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayIP(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayPort()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayPort(I)V

    .line 223
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayDualStack()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayDualStack(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v1, v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setServiceInfo(Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;)V

    return-object v1

    .line 169
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty value object(ServiceVo)"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 165
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty value object(ServerVo)"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 161
    :cond_9
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->getErrno()I

    move-result p1

    invoke-direct {v0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayException;-><init>(I)V

    throw v0

    .line 158
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty value object(TunnelVo)"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public call()Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mRelayServer:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 104
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServerId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 107
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServiceId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 111
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    const/4 v1, 0x1

    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    const-string v1, "command"

    const-string v2, "request_tunnel"

    .line 113
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "serverID"

    .line 114
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServerId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "id"

    .line 115
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServiceId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "location"

    .line 116
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mLocation:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Android "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "platform"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 119
    invoke-static {v1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mGson:Lcom/google/gson/Gson;

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Lcom/google/gson/JsonElement;)Ljava/lang/String;

    move-result-object v0

    .line 118
    invoke-static {v1, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 120
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mRelayServer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Serv.php"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 121
    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 122
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 124
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mHttpClient:Lokhttp3/OkHttpClient;

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    .line 128
    :try_start_0
    new-instance v2, Lcom/google/gson/stream/JsonReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 129
    :try_start_1
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mGson:Lcom/google/gson/Gson;

    const-class v1, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/stream/JsonReader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;

    .line 130
    invoke-direct {p0, v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->parse(Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getServiceInfo()Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 135
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 138
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayPort()I

    move-result v1

    if-lez v1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->mServiceId:Ljava/lang/String;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/ServiceId;->getProtocol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 143
    new-instance v3, Ljava/net/URL;

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->getRelayPort()I

    move-result v0

    const-string v5, ""

    invoke-direct {v3, v1, v4, v0, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayResult;

    const/4 v1, 0x7

    invoke-direct {v0, v3, v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;-><init>(Ljava/net/URL;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    invoke-virtual {v2}, Lcom/google/gson/stream/JsonReader;->close()V

    return-object v0

    .line 139
    :cond_0
    :try_start_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "relay port <= 0"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "relayAddress is empty"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "serviceInfo == null"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
    if-eqz v1, :cond_3

    .line 148
    invoke-virtual {v1}, Lcom/google/gson/stream/JsonReader;->close()V

    .line 150
    :cond_3
    throw v0

    .line 108
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "serviceId is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 105
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "serverId is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 102
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "relayServer is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
