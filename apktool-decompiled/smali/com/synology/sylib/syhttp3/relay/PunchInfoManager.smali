.class public Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;
.super Ljava/lang/Object;
.source "PunchInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;
    }
.end annotation


# static fields
.field private static sInstance:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;


# instance fields
.field private mPunchInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;",
            "Ljava/util/List<",
            "Lcom/synology/synoholepunch/PunchInfo;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    return-void
.end method

.method public static getInstance()Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;
    .locals 2

    .line 21
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    if-nez v0, :cond_1

    .line 22
    const-class v0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    monitor-enter v0

    .line 23
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    if-nez v1, :cond_0

    .line 24
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;-><init>()V

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    .line 26
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 28
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;

    return-object v0
.end method

.method private getKey(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;
    .locals 1

    .line 135
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    invoke-direct {v0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized add(Ljava/lang/String;Ljava/lang/String;Lcom/synology/synoholepunch/PunchInfo;)V
    .locals 2

    monitor-enter p0

    .line 32
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getKey(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 35
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getKey(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/synoholepunch/PunchInfo;

    .line 38
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result p2

    invoke-virtual {p3}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p2, v1, :cond_1

    .line 39
    monitor-exit p0

    return-void

    .line 42
    :cond_2
    :try_start_1
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/synology/synoholepunch/PunchInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 111
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getKey(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getDaemonInfo(I)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;
    .locals 4

    monitor-enter p0

    .line 123
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    .line 124
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 125
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz v3, :cond_1

    .line 126
    invoke-virtual {v3}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, p1, :cond_1

    .line 127
    monitor-exit p0

    return-object v1

    .line 131
    :cond_2
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getLastestPunchInfo(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/synoholepunch/PunchInfo;
    .locals 0

    monitor-enter p0

    .line 115
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 116
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/synoholepunch/PunchInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 117
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized remove(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 46
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 48
    monitor-exit p0

    return-void

    .line 50
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz v1, :cond_1

    .line 52
    invoke-virtual {v1}, Lcom/synology/synoholepunch/PunchInfo;->delete()V

    goto :goto_0

    .line 55
    :cond_2
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-direct {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->getKey(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/PunchInfoManager$DaemonInfo;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 56
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized remove(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    monitor-enter p0

    .line 59
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 61
    monitor-exit p0

    return-void

    .line 63
    :cond_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 64
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 65
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz p2, :cond_1

    .line 66
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v0

    if-ne v0, p3, :cond_1

    .line 67
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->delete()V

    .line 68
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 71
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    monitor-enter p0

    .line 74
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 76
    monitor-exit p0

    return-void

    .line 78
    :cond_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz p2, :cond_1

    .line 80
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 83
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stop(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    monitor-enter p0

    .line 86
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 88
    monitor-exit p0

    return-void

    .line 90
    :cond_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz p2, :cond_1

    .line 91
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->getTcpPort()I

    move-result v0

    if-ne v0, p3, :cond_1

    .line 92
    invoke-virtual {p2}, Lcom/synology/synoholepunch/PunchInfo;->stop()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 95
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized stopAll()V
    .locals 3

    monitor-enter p0

    .line 98
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/PunchInfoManager;->mPunchInfoMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    .line 99
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 101
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/synoholepunch/PunchInfo;

    if-eqz v2, :cond_1

    .line 103
    invoke-virtual {v2}, Lcom/synology/synoholepunch/PunchInfo;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 108
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
