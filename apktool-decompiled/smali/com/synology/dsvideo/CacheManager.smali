.class public Lcom/synology/dsvideo/CacheManager;
.super Ljava/lang/Object;
.source "CacheManager.java"


# static fields
.field private static sInstance:Lcom/synology/dsvideo/CacheManager;


# instance fields
.field private mCollectionVideoListCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mCollections:Lcom/synology/dsvideo/model/vo/CollectionListVo;

.field private mFolderCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/FolderItems;",
            ">;"
        }
    .end annotation
.end field

.field private mGroupListCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/GroupItems;",
            ">;"
        }
    .end annotation
.end field

.field private mGroupVideoListCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mHomePageLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

.field private mHomePageVideoListCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mLoadedLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

.field private mTimelineCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/TimelineItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private mVideoItemCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoListCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mFolderCache:Ljava/util/Map;

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mVideoItemCache:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageVideoListCache:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mGroupListCache:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mTimelineCache:Ljava/util/Map;

    return-void
.end method

.method private getCollectionVideoListKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    .line 138
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Collection:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getFolderKey(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "folder"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getGroupListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getGroupVideoListKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 242
    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getHomeVideoListKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Home:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance()Lcom/synology/dsvideo/CacheManager;
    .locals 2

    .line 33
    sget-object v0, Lcom/synology/dsvideo/CacheManager;->sInstance:Lcom/synology/dsvideo/CacheManager;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/synology/dsvideo/CacheManager;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/synology/dsvideo/CacheManager;->sInstance:Lcom/synology/dsvideo/CacheManager;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/synology/dsvideo/CacheManager;

    invoke-direct {v1}, Lcom/synology/dsvideo/CacheManager;-><init>()V

    sput-object v1, Lcom/synology/dsvideo/CacheManager;->sInstance:Lcom/synology/dsvideo/CacheManager;

    .line 38
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/dsvideo/CacheManager;->sInstance:Lcom/synology/dsvideo/CacheManager;

    return-object v0
.end method

.method private getVideoItemKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getVideoListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItems;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 294
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 295
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 296
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getWatchRatio()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/VideoItem;->setWatchRatio(F)V

    .line 297
    invoke-static {v0, p2}, Lcom/synology/dsvideo/Utils;->updateFileWatchRatio(Lcom/synology/dsvideo/model/VideoItem;Lcom/synology/dsvideo/model/VideoItem;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/FolderItems;)V
    .locals 0

    .line 143
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getFolderKey(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 144
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mFolderCache:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public clear()V
    .locals 0

    .line 304
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearLoadedLibraries()V

    .line 305
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearHomePageLibraries()V

    .line 306
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearHomeVideoListCache()V

    .line 307
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearVideoListCache()V

    .line 308
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearFolderContentCache()V

    .line 309
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearVideoItemCache()V

    .line 310
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearCollectionListCache()V

    .line 311
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearCollectionVideoListCache()V

    .line 312
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearGroupVideoListCache()V

    .line 313
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearGroupListCache()V

    .line 314
    invoke-virtual {p0}, Lcom/synology/dsvideo/CacheManager;->clearTimelineItemCache()V

    return-void
.end method

.method public clearCollectionListCache()V
    .locals 1

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollections:Lcom/synology/dsvideo/model/vo/CollectionListVo;

    return-void
.end method

.method public clearCollectionVideoListCache()V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearFolderContentCache()V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mFolderCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearGroupListCache()V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mGroupListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearGroupVideoListCache()V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearHomePageLibraries()V
    .locals 1

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-void
.end method

.method public clearHomeVideoListCache()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearLoadedLibraries()V
    .locals 1

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mLoadedLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-void
.end method

.method public clearTimelineItemCache()V
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mTimelineCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearVideoItemCache()V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mVideoItemCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public clearVideoListCache()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1

    .line 128
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 129
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    return-object p1
.end method

.method public getCollectionsCache()Lcom/synology/dsvideo/model/vo/CollectionListVo;
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollections:Lcom/synology/dsvideo/model/vo/CollectionListVo;

    return-object v0
.end method

.method public getFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItems;
    .locals 0

    .line 148
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getFolderKey(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 149
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mFolderCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/FolderItems;

    return-object p1
.end method

.method public getGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItems;
    .locals 0

    .line 257
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getGroupListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 258
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/GroupItems;

    return-object p1
.end method

.method public getGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 0

    .line 232
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/CacheManager;->getGroupVideoListKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 233
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    return-object p1
.end method

.method public getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-object v0
.end method

.method public getHomeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 1

    .line 80
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/CacheManager;->getHomeVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 81
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageVideoListCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    return-object p1
.end method

.method public getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mLoadedLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-object v0
.end method

.method public getTimelineItemCache(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/TimelineItem;",
            ">;"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mTimelineCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getVideoItemCache(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 178
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoItemKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 179
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoItemCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    return-object p1
.end method

.method public getVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;
    .locals 0

    .line 104
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 105
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    return-object p1
.end method

.method public putCollectionVideoListCache(Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 1

    .line 118
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 119
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/GroupItems;)V
    .locals 0

    .line 247
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getGroupListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 248
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupListCache:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 0

    .line 222
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/CacheManager;->getGroupVideoListKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 223
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putHomeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 1

    .line 75
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/CacheManager;->getHomeVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 76
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageVideoListCache:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putTimelineItemCache(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/TimelineItem;",
            ">;)V"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mTimelineCache:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putVideoItemCache(Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 168
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoItemKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 169
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoItemCache:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public putVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 0

    .line 94
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 95
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeCollectionVideoListCache(Ljava/lang/String;)V
    .locals 1

    .line 123
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 124
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V
    .locals 0

    .line 153
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getFolderKey(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 154
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mFolderCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V
    .locals 0

    .line 252
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getGroupListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 253
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 227
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/CacheManager;->getGroupVideoListKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 228
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeTimelineItemCache(Ljava/lang/String;)V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mTimelineCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeVideoItemCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 173
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoItemKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 174
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoItemCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V
    .locals 0

    .line 99
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getUniqueKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/CacheManager;->getVideoListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 100
    iget-object p2, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setCollectionsCache(Lcom/synology/dsvideo/model/vo/CollectionListVo;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/synology/dsvideo/CacheManager;->mCollections:Lcom/synology/dsvideo/model/vo/CollectionListVo;

    return-void
.end method

.method public setHomePageLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-void
.end method

.method public setLoadedLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/dsvideo/CacheManager;->mLoadedLibraries:Lcom/synology/dsvideo/model/vo/LibraryListVo;

    return-void
.end method

.method public updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 5

    const-string v0, "recently_watched"

    const-string v1, "recently_release"

    const-string v2, "all"

    const-string v3, "recently_added"

    .line 270
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getLibraryId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    .line 273
    aget-object v3, v0, v2

    .line 274
    invoke-direct {p0, v1, v3}, Lcom/synology/dsvideo/CacheManager;->getVideoListKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 275
    iget-object v4, p0, Lcom/synology/dsvideo/CacheManager;->mVideoListCache:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/VideoItems;

    .line 276
    invoke-direct {p0, v3, p1}, Lcom/synology/dsvideo/CacheManager;->updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItems;Lcom/synology/dsvideo/model/VideoItem;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 279
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mHomePageVideoListCache:Ljava/util/Map;

    invoke-direct {p0, v1}, Lcom/synology/dsvideo/CacheManager;->getHomeVideoListKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItems;

    .line 280
    invoke-direct {p0, v0, p1}, Lcom/synology/dsvideo/CacheManager;->updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItems;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 282
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mGroupVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/VideoItems;

    .line 283
    invoke-direct {p0, v1, p1}, Lcom/synology/dsvideo/CacheManager;->updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItems;Lcom/synology/dsvideo/model/VideoItem;)V

    goto :goto_1

    .line 286
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/CacheManager;->mCollectionVideoListCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/VideoItems;

    .line 287
    invoke-direct {p0, v1, p1}, Lcom/synology/dsvideo/CacheManager;->updateVideoWatchRatio(Lcom/synology/dsvideo/model/VideoItems;Lcom/synology/dsvideo/model/VideoItem;)V

    goto :goto_2

    :cond_2
    return-void
.end method
