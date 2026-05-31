.class public Lcom/synology/dsvideo/LibraryWatchTimeHelper;
.super Ljava/lang/Object;
.source "LibraryWatchTimeHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLastWatchedTime(Lcom/synology/dsvideo/net/WebApiConnectionManager;Lcom/synology/dsvideo/model/vo/Library;)J
    .locals 6

    .line 22
    const-wide/16 v0, 0x0

    :try_start_0
    const-string v2, "recently_watched"

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {p0, p1, v2, v4, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getVideoList(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;II)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v2

    .line 23
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v2

    .line 24
    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    .line 28
    :cond_0
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 29
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getLastWatched()J

    move-result-wide v3

    .line 31
    cmp-long v5, v3, v0

    if-lez v5, :cond_1

    .line 32
    return-wide v3

    .line 35
    :cond_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v3

    .line 36
    const-string v4, "tvshow"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 37
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 38
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 40
    :try_start_1
    invoke-virtual {p0, p1, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getTVShowEpisodes(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object p0

    .line 41
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p0

    .line 42
    if-eqz p0, :cond_4

    .line 43
    nop

    .line 44
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-wide v2, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    .line 45
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getLastWatched()J

    move-result-wide v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 46
    cmp-long p1, v4, v2

    if-lez p1, :cond_2

    .line 47
    move-wide v2, v4

    .line 49
    :cond_2
    goto :goto_0

    .line 50
    :cond_3
    return-wide v2

    .line 53
    :cond_4
    goto :goto_1

    .line 52
    :catch_0
    move-exception p0

    .line 56
    :cond_5
    :goto_1
    return-wide v0

    .line 25
    :cond_6
    :goto_2
    return-wide v0

    .line 57
    :catch_1
    move-exception p0

    .line 58
    return-wide v0
.end method

.method public static sortLibrariesByLastWatched(Lcom/synology/dsvideo/net/WebApiConnectionManager;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/dsvideo/net/WebApiConnectionManager;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;)V"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 67
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 68
    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 72
    :try_start_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 73
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/model/vo/Library;

    .line 74
    new-instance v5, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;

    invoke-direct {v5, p0, v4}, Lcom/synology/dsvideo/LibraryWatchTimeHelper$1;-><init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;Lcom/synology/dsvideo/model/vo/Library;)V

    invoke-interface {v1, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v5

    .line 79
    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    goto :goto_0

    .line 83
    :cond_0
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    :try_start_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Future;

    invoke-interface {v4}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    goto :goto_2

    .line 86
    :catch_0
    move-exception v3

    .line 87
    :try_start_2
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 89
    :goto_2
    goto :goto_1

    .line 91
    :cond_1
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 92
    nop

    .line 95
    new-instance p0, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/LibraryWatchTimeHelper$2;-><init>(Ljava/util/Map;)V

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 104
    return-void

    .line 91
    :catchall_0
    move-exception p0

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 92
    throw p0
.end method
