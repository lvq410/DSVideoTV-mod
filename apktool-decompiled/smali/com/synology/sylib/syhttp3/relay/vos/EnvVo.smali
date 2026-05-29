.class public Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;
.super Ljava/lang/Object;
.source "EnvVo.java"


# instance fields
.field private control_host:Ljava/lang/String;

.field private relay_region:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getControlHost()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;->control_host:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayRegion()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/vos/EnvVo;->relay_region:Ljava/lang/String;

    return-object v0
.end method
