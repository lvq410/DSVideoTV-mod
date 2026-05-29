.class public Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;
.super Ljava/lang/Object;
.source "ServerInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InterfaceInfo"
.end annotation


# instance fields
.field private mIP:Ljava/lang/String;

.field private mIPv6s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;"
        }
    .end annotation
.end field

.field private mMask:Ljava/lang/String;

.field private mName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIPv6s:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 156
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 163
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;

    .line 164
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIP:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIP:Ljava/lang/String;

    .line 165
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mMask:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mMask:Ljava/lang/String;

    .line 166
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mName:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mName:Ljava/lang/String;

    .line 167
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIPv6s:Ljava/util/List;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIPv6s:Ljava/util/List;

    .line 168
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 169
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getIP()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIP:Ljava/lang/String;

    return-object v0
.end method

.method public getIPv6s()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIPv6s:Ljava/util/List;

    return-object v0
.end method

.method public getMask()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mMask:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public setIP(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIP:Ljava/lang/String;

    return-void
.end method

.method public setIPv6s(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/net/Inet6Address;",
            ">;)V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mIPv6s:Ljava/util/List;

    return-void
.end method

.method public setMask(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mMask:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo$InterfaceInfo;->mName:Ljava/lang/String;

    return-void
.end method
