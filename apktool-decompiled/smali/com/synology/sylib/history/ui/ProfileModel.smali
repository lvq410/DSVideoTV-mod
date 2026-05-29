.class public Lcom/synology/sylib/history/ui/ProfileModel;
.super Ljava/lang/Object;
.source "ProfileModel.java"


# instance fields
.field private account:Ljava/lang/String;

.field private address:Ljava/lang/String;

.field private adminHttpPort:J

.field private adminHttpsPort:J

.field private isHttps:Z

.field private name:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private type:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5

    if-eqz p1, :cond_0

    .line 102
    const-class v0, Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    check-cast p1, Lcom/synology/sylib/history/ui/ProfileModel;

    .line 104
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->name:Ljava/lang/String;

    .line 105
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->address:Ljava/lang/String;

    .line 106
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpPort:J

    .line 107
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAdminHttpPort()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(JJ)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpsPort:J

    .line 108
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getAdminHttpsPort()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(JJ)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->account:Ljava/lang/String;

    return-object v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getAdminHttpPort()J
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpPort:J

    return-wide v0
.end method

.method public getAdminHttpsPort()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpsPort:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->type:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 91
    new-instance v0, Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    const/16 v1, 0x11

    const/16 v2, 0x1f

    invoke-direct {v0, v1, v2}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;-><init>(II)V

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->name:Ljava/lang/String;

    .line 92
    invoke-virtual {v0, v1}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->address:Ljava/lang/String;

    .line 93
    invoke-virtual {v0, v1}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpPort:J

    .line 94
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(J)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpsPort:J

    .line 95
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->append(J)Lorg/apache/commons/lang3/builder/HashCodeBuilder;

    move-result-object v0

    .line 96
    invoke-virtual {v0}, Lorg/apache/commons/lang3/builder/HashCodeBuilder;->hashCode()I

    move-result v0

    return v0
.end method

.method public isHttps()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->isHttps:Z

    return v0
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->account:Ljava/lang/String;

    if-eq v0, p1, :cond_0

    .line 65
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->account:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->address:Ljava/lang/String;

    if-eq v0, p1, :cond_0

    .line 35
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->address:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setAdminHttpPort(J)V
    .locals 3

    .line 44
    iget-wide v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpPort:J

    cmp-long v2, v0, p1

    if-eqz v2, :cond_0

    .line 45
    iput-wide p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpPort:J

    :cond_0
    return-void
.end method

.method public setAdminHttpsPort(J)V
    .locals 3

    .line 54
    iget-wide v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpsPort:J

    cmp-long v2, v0, p1

    if-eqz v2, :cond_0

    .line 55
    iput-wide p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->adminHttpsPort:J

    :cond_0
    return-void
.end method

.method public setHttps(Z)V
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->isHttps:Z

    if-eq v0, p1, :cond_0

    .line 85
    iput-boolean p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->isHttps:Z

    :cond_0
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->name:Ljava/lang/String;

    if-eq v0, p1, :cond_0

    .line 25
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->name:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileModel;->password:Ljava/lang/String;

    if-eq v0, p1, :cond_0

    .line 75
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->password:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setType(Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;)V
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileModel;->type:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    return-void
.end method
