.class public Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;
.super Ljava/lang/Object;
.source "ServiceInfo.java"


# instance fields
.field private mExtPort:I

.field private mId:Ljava/lang/String;

.field private mPort:I

.field private mRelayDualStack:Ljava/lang/String;

.field private mRelayIP:Ljava/lang/String;

.field private mRelayPort:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 69
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 76
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    .line 77
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mId:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mId:Ljava/lang/String;

    .line 78
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mPort:I

    iget v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mPort:I

    .line 79
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(II)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mExtPort:I

    iget v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mExtPort:I

    .line 80
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(II)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    .line 81
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayPort:I

    iget p1, p1, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayPort:I

    .line 82
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(II)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 83
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getExtPort()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mExtPort:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mId:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mPort:I

    return v0
.end method

.method public getRelayAddress()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayDualStack:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayDualStack()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayDualStack:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayIP()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    return-object v0
.end method

.method public getRelayPort()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayPort:I

    return v0
.end method

.method public hasRelayInfo()Z
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayPort:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setExtPort(I)V
    .locals 0

    .line 29
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mExtPort:I

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 13
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mId:Ljava/lang/String;

    return-void
.end method

.method public setPort(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mPort:I

    return-void
.end method

.method public setRelayDualStack(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayDualStack:Ljava/lang/String;

    return-void
.end method

.method public setRelayIP(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayIP:Ljava/lang/String;

    return-void
.end method

.method public setRelayPort(I)V
    .locals 0

    .line 52
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->mRelayPort:I

    return-void
.end method
