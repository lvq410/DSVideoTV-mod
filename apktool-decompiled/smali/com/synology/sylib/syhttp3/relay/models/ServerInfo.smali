.class public Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;
.super Ljava/lang/Object;
.source "ServerInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;
    }
.end annotation


# instance fields
.field private mDDNS:Ljava/lang/String;

.field private mExternalIP:Ljava/lang/String;

.field private mFQDN:Ljava/lang/String;

.field private mGateway:Ljava/lang/String;

.field private mIPv6Tunnels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;"
        }
    .end annotation
.end field

.field private mInterfaceInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mServerId:Ljava/lang/String;

.field private mServerId2:Ljava/lang/String;

.field private mTCPPunchPort:I

.field private mUDPPunchPort:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mUDPPunchPort:I

    .line 74
    iput v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mTCPPunchPort:I

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mInterfaceInfos:Ljava/util/List;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mIPv6Tunnels:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 100
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 107
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    .line 108
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId:Ljava/lang/String;

    .line 109
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mDDNS:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mDDNS:Ljava/lang/String;

    .line 110
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mFQDN:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mFQDN:Ljava/lang/String;

    .line 111
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mGateway:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mGateway:Ljava/lang/String;

    .line 112
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mExternalIP:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mExternalIP:Ljava/lang/String;

    .line 113
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mUDPPunchPort:I

    iget v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mUDPPunchPort:I

    .line 114
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(II)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mTCPPunchPort:I

    iget v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mTCPPunchPort:I

    .line 115
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(II)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mInterfaceInfos:Ljava/util/List;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mInterfaceInfos:Ljava/util/List;

    .line 116
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mIPv6Tunnels:Ljava/util/List;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mIPv6Tunnels:Ljava/util/List;

    .line 117
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 118
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getDDNS()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mDDNS:Ljava/lang/String;

    return-object v0
.end method

.method public getExternalIP()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mExternalIP:Ljava/lang/String;

    return-object v0
.end method

.method public getFQDN()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mFQDN:Ljava/lang/String;

    return-object v0
.end method

.method public getGateway()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mGateway:Ljava/lang/String;

    return-object v0
.end method

.method public getIPv6Tunnels()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mIPv6Tunnels:Ljava/util/List;

    return-object v0
.end method

.method public getInterfaceInfos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mInterfaceInfos:Ljava/util/List;

    return-object v0
.end method

.method public getServerId()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId2()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId2:Ljava/lang/String;

    return-object v0
.end method

.method public getTCPPunchPort()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mTCPPunchPort:I

    return v0
.end method

.method public getUDPPunchPort()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mUDPPunchPort:I

    return v0
.end method

.method public setDDNS(Ljava/lang/String;)V
    .locals 1

    .line 33
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "NULL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 36
    :cond_1
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mDDNS:Ljava/lang/String;

    return-void
.end method

.method public setExternalIP(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mExternalIP:Ljava/lang/String;

    return-void
.end method

.method public setFQDN(Ljava/lang/String;)V
    .locals 1

    .line 44
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "NULL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 47
    :cond_1
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mFQDN:Ljava/lang/String;

    return-void
.end method

.method public setGateway(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mGateway:Ljava/lang/String;

    return-void
.end method

.method public setIPv6Tunnels(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;)V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mIPv6Tunnels:Ljava/util/List;

    return-void
.end method

.method public setInterfaceInfos(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mInterfaceInfos:Ljava/util/List;

    return-void
.end method

.method public setServerId(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId:Ljava/lang/String;

    return-void
.end method

.method public setServerId2(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mServerId2:Ljava/lang/String;

    return-void
.end method

.method public setTCPPunchPort(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mTCPPunchPort:I

    return-void
.end method

.method public setUDPPunchPort(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->mUDPPunchPort:I

    return-void
.end method
