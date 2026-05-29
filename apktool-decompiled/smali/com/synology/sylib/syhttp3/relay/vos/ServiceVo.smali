.class public Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;
.super Ljava/lang/Object;
.source "ServiceVo.java"


# instance fields
.field private ext_port:I

.field private id:Ljava/lang/String;

.field private pingpong:Ljava/lang/String;

.field private port:I

.field private relay_dualstack:Ljava/lang/String;

.field private relay_ip:Ljava/lang/String;

.field private relay_port:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getExtPort()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->ext_port:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getPongpong()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->pingpong:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->port:I

    return v0
.end method

.method public getRelayDualStack()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->relay_dualstack:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayIP()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->relay_ip:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayPort()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/ServiceVo;->relay_port:I

    return v0
.end method
