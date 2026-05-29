.class public Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;
.super Ljava/lang/Object;
.source "DSMInfo.java"


# instance fields
.field private mEnvInfo:Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

.field private mRelayServers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

.field private mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseServerInfo(Ljava/lang/String;Ljava/io/InputStream;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const/4 v1, 0x0

    .line 70
    :try_start_0
    new-instance v2, Lcom/google/gson/stream/JsonReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, p1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 71
    :try_start_1
    const-class p1, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;

    invoke-virtual {v0, v2, p1}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/stream/JsonReader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;

    if-eqz p1, :cond_c

    .line 76
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;-><init>()V

    .line 77
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->getErrno()I

    move-result v1

    if-eqz v1, :cond_1

    .line 79
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->getSites()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 80
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 81
    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setRelayServers(Ljava/util/List;)V

    goto/16 :goto_3

    .line 83
    :cond_0
    new-instance p0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-direct {p0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayException;-><init>(I)V

    throw p0

    .line 86
    :cond_1
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->getServer()Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 90
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->getService()Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 95
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->getEnv()Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 97
    new-instance v4, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    invoke-direct {v4}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;-><init>()V

    .line 98
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;->getRelayRegion()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->setRelayRegion(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;->getControlHost()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->setControlHost(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v0, v4}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setEnvInfo(Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;)V

    .line 103
    :cond_2
    new-instance p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    invoke-direct {p1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;-><init>()V

    .line 104
    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setServerId(Ljava/lang/String;)V

    .line 105
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getServerID()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setServerId2(Ljava/lang/String;)V

    .line 106
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getDDNS()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setDDNS(Ljava/lang/String;)V

    .line 107
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getFQDN()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setFQDN(Ljava/lang/String;)V

    .line 108
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getGateway()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setGateway(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getExternal()Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 111
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;->getIP()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setExternalIP(Ljava/lang/String;)V

    .line 113
    :cond_3
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getUDPPunchPort()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setUDPPunchPort(I)V

    .line 114
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getTCPPunchPort()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setTCPPunchPort(I)V

    .line 116
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getInterface()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 118
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 119
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;

    .line 120
    new-instance v6, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;

    invoke-direct {v6}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;-><init>()V

    .line 121
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getIP()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setIP(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getMask()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setMask(Ljava/lang/String;)V

    .line 123
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setName(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v5}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;->getIPv6()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 127
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 128
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;

    .line 129
    invoke-virtual {v8}, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/net/Inet6Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v8

    check-cast v8, Ljava/net/Inet6Address;

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 131
    :cond_4
    invoke-virtual {v6, v7}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->setIPv6s(Ljava/util/List;)V

    .line 133
    :cond_5
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 135
    :cond_6
    invoke-virtual {p1, v4}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setInterfaceInfos(Ljava/util/List;)V

    .line 138
    :cond_7
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->getIPv6Tunnel()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 140
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 141
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;

    .line 142
    invoke-virtual {v4}, Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/net/Inet6Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    check-cast v4, Ljava/net/Inet6Address;

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 144
    :cond_8
    invoke-virtual {p1, v1}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->setIPv6Tunnels(Ljava/util/List;)V

    .line 146
    :cond_9
    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setServerInfo(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;)V

    .line 148
    new-instance p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;-><init>()V

    .line 149
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setId(Ljava/lang/String;)V

    .line 150
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getPort()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setPort(I)V

    .line 151
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getExtPort()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setExtPort(I)V

    .line 152
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayIP()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayIP(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayPort()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayPort(I)V

    .line 154
    invoke-virtual {v3}, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->getRelayDualStack()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->setRelayDualStack(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->setServiceInfo(Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    :goto_3
    invoke-static {v2}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    return-object v0

    .line 92
    :cond_a
    :try_start_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "empty value object(ServiceVo)"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 88
    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "empty value object(ServerVo)"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 73
    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "empty value object(DSMInfoVo)"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_4

    :catchall_1
    move-exception p0

    .line 159
    :goto_4
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 160
    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 166
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 173
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    .line 174
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mEnvInfo:Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mEnvInfo:Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    .line 175
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    .line 176
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    .line 177
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mRelayServers:Ljava/util/List;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mRelayServers:Ljava/util/List;

    .line 178
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 179
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getEnvInfo()Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mEnvInfo:Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    return-object v0
.end method

.method public getRelayServers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mRelayServers:Ljava/util/List;

    return-object v0
.end method

.method public getServerInfo()Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    return-object v0
.end method

.method public getServiceInfo()Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    return-object v0
.end method

.method public setEnvInfo(Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mEnvInfo:Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    return-void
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

    .line 56
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mRelayServers:Ljava/util/List;

    return-void
.end method

.method public setServerInfo(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServerInfo:Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    return-void
.end method

.method public setServiceInfo(Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->mServiceInfo:Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    return-void
.end method
