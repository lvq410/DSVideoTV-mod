.class public Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;
.super Ljava/lang/Object;
.source "PingPongVo.java"


# instance fields
.field private boot_done:Z

.field private ezid:Ljava/lang/String;

.field private success:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEzId()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;->ezid:Ljava/lang/String;

    return-object v0
.end method

.method public isBootDone()Z
    .locals 1

    .line 6
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;->boot_done:Z

    return v0
.end method

.method public isSuccess()Z
    .locals 1

    .line 16
    iget-boolean v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;->success:Z

    return v0
.end method
