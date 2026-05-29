.class public Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;
.super Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;
.source "DSMInfoVo.java"


# instance fields
.field private client:Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;

.field private env:Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;

.field private server:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

.field private service:Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;

.field private sites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;-><init>()V

    return-void
.end method


# virtual methods
.method public getClient()Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->client:Lcom/synology/sylib/syhttp3/relay/vos/ClientVo;

    return-object v0
.end method

.method public getEnv()Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->env:Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;

    return-object v0
.end method

.method public getServer()Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->server:Lcom/synology/sylib/syhttp3/relay/vos/ServerVo;

    return-object v0
.end method

.method public getService()Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->service:Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;

    return-object v0
.end method

.method public getSites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/DSMInfoVo;->sites:Ljava/util/List;

    return-object v0
.end method
