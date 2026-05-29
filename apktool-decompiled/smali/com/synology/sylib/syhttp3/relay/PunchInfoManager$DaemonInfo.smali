.class public Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;
.super Ljava/lang/Object;
.source "PunchInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DaemonInfo"
.end annotation


# instance fields
.field serverID:Ljava/lang/String;

.field serviceID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 143
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serverID:Ljava/lang/String;

    .line 144
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serviceID:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 162
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 168
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    .line 169
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serverID:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serverID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serviceID:Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serviceID:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1
.end method

.method public getServerID()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serverID:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceID()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serviceID:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 157
    new-instance v0, Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    const/16 v1, 0x11

    const/16 v2, 0x1f

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;-><init>(II)V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serverID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;->serviceID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->toHashCode()I

    move-result v0

    return v0
.end method
