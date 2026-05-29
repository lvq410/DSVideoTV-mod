.class public Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;
.super Ljava/lang/Object;
.source "EnvInfo.java"


# instance fields
.field private mControlHost:Ljava/lang/String;

.field private mRelayRegion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 25
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 32
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    .line 33
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mRelayRegion:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mRelayRegion:Ljava/lang/String;

    .line 34
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mControlHost:Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mControlHost:Ljava/lang/String;

    .line 35
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 36
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getControlHost()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mControlHost:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayRegion()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mRelayRegion:Ljava/lang/String;

    return-object v0
.end method

.method public setControlHost(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mControlHost:Ljava/lang/String;

    return-void
.end method

.method public setRelayRegion(Ljava/lang/String;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->mRelayRegion:Ljava/lang/String;

    return-void
.end method
