.class public Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;
.super Ljava/lang/Object;
.source "ServerVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;
    }
.end annotation


# instance fields
.field private behind_nat:Z

.field private ddns:Ljava/lang/String;

.field private ds_state:Ljava/lang/String;

.field private external:Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;

.field private fqdn:Ljava/lang/String;

.field private gateway:Ljava/lang/String;

.field private interface_:Ljava/util/List;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "interface"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;",
            ">;"
        }
    .end annotation
.end field

.field private ipv6_tunnel:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;",
            ">;"
        }
    .end annotation
.end field

.field private serverID:Ljava/lang/String;

.field private tcp_punch_port:I

.field private udp_punch_port:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDDNS()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->ddns:Ljava/lang/String;

    return-object v0
.end method

.method public getDSState()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->ds_state:Ljava/lang/String;

    return-object v0
.end method

.method public getExternal()Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->external:Lcom/synology/sylib/syhttp3/relay/vos/ExternalVo;

    return-object v0
.end method

.method public getFQDN()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->fqdn:Ljava/lang/String;

    return-object v0
.end method

.method public getGateway()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->gateway:Ljava/lang/String;

    return-object v0
.end method

.method public getIPv6Tunnel()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/IPv6Vo;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->ipv6_tunnel:Ljava/util/List;

    return-object v0
.end method

.method public getInterface()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/relay/vos/ServerVo$InterfaceVo;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->interface_:Ljava/util/List;

    return-object v0
.end method

.method public getServerID()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->serverID:Ljava/lang/String;

    return-object v0
.end method

.method public getTCPPunchPort()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->tcp_punch_port:I

    return v0
.end method

.method public getUDPPunchPort()I
    .locals 1

    .line 74
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->udp_punch_port:I

    return v0
.end method

.method public isBehindNAT()Z
    .locals 1

    .line 69
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;->behind_nat:Z

    return v0
.end method
