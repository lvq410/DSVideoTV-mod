.class public Lcom/synology/sylib/history/HistoryExtraData;
.super Ljava/lang/Object;
.source "HistoryExtraData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;,
        Lcom/synology/sylib/history/HistoryExtraData$Ports;
    }
.end annotation


# instance fields
.field private mAppDatas:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;",
            ">;"
        }
    .end annotation
.end field

.field private mServicePorts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/history/HistoryExtraData$Ports;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryManager$SynoService;IIZZLjava/lang/String;)V
    .locals 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    .line 18
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    invoke-static {p2}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/synology/sylib/history/HistoryExtraData$Ports;

    invoke-direct {v2, p3, p4}, Lcom/synology/sylib/history/HistoryExtraData$Ports;-><init>(II)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    new-instance p3, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    invoke-direct {p3, p2, p5, p6, p7}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;-><init>(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;ZZLjava/lang/String;)V

    .line 22
    iget-object p2, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addServicePorts(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;Lcom/synology/sylib/history/HistoryExtraData$Ports;)V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    .line 33
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    invoke-static {p1}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getAppLoginData(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    return-object p1
.end method

.method public getFirstDSMapp()Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;
    .locals 5

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 67
    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    .line 68
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v3

    sget-object v4, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    if-ne v3, v4, :cond_1

    return-object v2

    :cond_2
    return-object v1
.end method

.method public getHttpPortByApp(Ljava/lang/String;)I
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getPortsByApp(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpPort()I

    move-result p1

    return p1
.end method

.method public getHttpsPortByApp(Ljava/lang/String;)I
    .locals 0

    .line 80
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getPortsByApp(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpsPort()I

    move-result p1

    return p1
.end method

.method public getIsHttpsByApp(Ljava/lang/String;)Z
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 51
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    if-eqz p1, :cond_1

    .line 53
    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->isHttps()Z

    move-result p1

    return p1

    .line 55
    :cond_1
    iget-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    const-string v0, "com.synology.dsfinder"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    if-eqz p1, :cond_2

    .line 57
    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->isHttps()Z

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method public getIsSavePasswordByApp(Ljava/lang/String;)Z
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 104
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 105
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->isSavePassword()Z

    move-result p1

    return p1

    .line 106
    :cond_1
    iget-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    const-string v0, "com.synology.dsfinder"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 107
    iget-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->isSavePassword()Z

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method public getPortsByApp(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$Ports;
    .locals 0

    .line 84
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceByApp(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getServicePorts(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object p1

    return-object p1
.end method

.method public getServiceByApp(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    if-nez v0, :cond_1

    const-string v0, "com.synology.dsphoto"

    .line 90
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 91
    sget-object p1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->PHOTO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object p1

    .line 93
    :cond_0
    sget-object p1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object p1

    .line 96
    :cond_1
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object p1

    return-object p1
.end method

.method public getServicePorts(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Lcom/synology/sylib/history/HistoryExtraData$Ports;
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 38
    new-instance v0, Lcom/synology/sylib/history/HistoryExtraData$Ports;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpPort()I

    move-result v1

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpsPort()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;-><init>(II)V

    return-object v0

    .line 40
    :cond_0
    invoke-static {p1}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/HistoryExtraData$Ports;

    if-nez v0, :cond_1

    .line 42
    new-instance v0, Lcom/synology/sylib/history/HistoryExtraData$Ports;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpPort()I

    move-result v1

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpsPort()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;-><init>(II)V

    :cond_1
    return-object v0
.end method

.method public getSessionByApp(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getSession()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public listAppLoginData()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public update(Ljava/lang/String;Lcom/synology/sylib/history/HistoryExtraData;)V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData;->mAppDatas:Ljava/util/Map;

    invoke-virtual {p2, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getAppLoginData(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    invoke-virtual {p2, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceByApp(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v0

    .line 131
    iget-object v1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    invoke-static {v0}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/HistoryExtraData$Ports;

    .line 132
    invoke-virtual {p2, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getPortsByApp(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryExtraData$Ports;

    move-result-object v2

    if-nez v1, :cond_0

    .line 134
    iget-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    invoke-static {v0}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 136
    :cond_0
    invoke-virtual {p2, p1}, Lcom/synology/sylib/history/HistoryExtraData;->getIsHttpsByApp(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 137
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpsPort()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->setHttpsPort(I)V

    goto :goto_0

    .line 139
    :cond_1
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->getHttpPort()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/synology/sylib/history/HistoryExtraData$Ports;->setHttpPort(I)V

    .line 141
    :goto_0
    iget-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData;->mServicePorts:Ljava/util/Map;

    invoke-static {v0}, Lcom/synology/sylib/history/HistoryExtraData;->getServiceKey(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method
