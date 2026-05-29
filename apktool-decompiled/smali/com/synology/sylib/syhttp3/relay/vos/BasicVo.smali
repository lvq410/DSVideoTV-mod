.class public Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;
.super Ljava/lang/Object;
.source "BasicVo.java"


# instance fields
.field private command:Ljava/lang/String;

.field private errinfo:Ljava/lang/String;

.field private errno:I

.field private version:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommand()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;->command:Ljava/lang/String;

    return-object v0
.end method

.method public getErrinfo()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;->errinfo:Ljava/lang/String;

    return-object v0
.end method

.method public getErrno()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;->errno:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    .line 7
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/BasicVo;->version:I

    return v0
.end method
