.class public Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;
.super Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;
.source "TunnelVo.java"


# instance fields
.field private client:Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;

.field private env:Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;

.field private server:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

.field private service:Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;-><init>()V

    return-void
.end method


# virtual methods
.method public getClient()Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->client:Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;

    return-object v0
.end method

.method public getEnv()Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->env:Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;

    return-object v0
.end method

.method public getServer()Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->server:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

    return-object v0
.end method

.method public getService()Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/TunnelVo;->service:Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;

    return-object v0
.end method
