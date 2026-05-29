.class public Lcom/synology/dsvideo/loader/CollectionVideoListLoader;
.super Lcom/synology/dsvideo/loader/ItemListLoader;
.source "CollectionVideoListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/loader/ItemListLoader<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field mCollection:Lcom/synology/dsvideo/model/vo/Collection;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/vo/Collection;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 23
    iput-object p2, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->mCollection:Lcom/synology/dsvideo/model/vo/Collection;

    return-void
.end method


# virtual methods
.method public clearCache()V
    .locals 2

    .line 28
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->mCollection:Lcom/synology/dsvideo/model/vo/Collection;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->removeCollectionVideoListCache(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->getVideoCache()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method

.method public getVideoCache()Lcom/synology/dsvideo/model/VideoItems;
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->mCollection:Lcom/synology/dsvideo/model/vo/Collection;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method

.method protected loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;)",
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$1;-><init>(Lcom/synology/dsvideo/loader/CollectionVideoListLoader;II)V

    .line 49
    new-instance p1, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$2;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$2;-><init>(Lcom/synology/dsvideo/loader/CollectionVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 56
    new-instance p1, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;-><init>(Lcom/synology/dsvideo/loader/CollectionVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 65
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method public bridge synthetic putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 0

    .line 19
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method

.method public putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 2

    .line 38
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->mCollection:Lcom/synology/dsvideo/model/vo/Collection;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/CacheManager;->putCollectionVideoListCache(Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
