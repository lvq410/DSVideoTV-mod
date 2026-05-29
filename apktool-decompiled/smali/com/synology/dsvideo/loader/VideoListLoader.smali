.class public Lcom/synology/dsvideo/loader/VideoListLoader;
.super Lcom/synology/dsvideo/loader/ItemListLoader;
.source "VideoListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/loader/ItemListLoader<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field private mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/Common$VideoCategory;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 25
    iput-object p2, p0, Lcom/synology/dsvideo/loader/VideoListLoader;->mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/loader/VideoListLoader;)Lcom/synology/dsvideo/Common$VideoCategory;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/synology/dsvideo/loader/VideoListLoader;->mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;

    return-object p0
.end method


# virtual methods
.method public clearCache()V
    .locals 3

    .line 30
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/loader/VideoListLoader;->mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-virtual {v2}, Lcom/synology/dsvideo/Common$VideoCategory;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->removeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getVideoCache()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method

.method public getVideoCache()Lcom/synology/dsvideo/model/VideoItems;
    .locals 3

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/loader/VideoListLoader;->mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-virtual {v2}, Lcom/synology/dsvideo/Common$VideoCategory;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->getVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 45
    new-instance v0, Lcom/synology/dsvideo/loader/VideoListLoader$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/loader/VideoListLoader$1;-><init>(Lcom/synology/dsvideo/loader/VideoListLoader;II)V

    .line 52
    new-instance p1, Lcom/synology/dsvideo/loader/VideoListLoader$2;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/VideoListLoader$2;-><init>(Lcom/synology/dsvideo/loader/VideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 60
    new-instance p1, Lcom/synology/dsvideo/loader/VideoListLoader$3;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/VideoListLoader$3;-><init>(Lcom/synology/dsvideo/loader/VideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 69
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method public bridge synthetic putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 0

    .line 20
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/VideoListLoader;->putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method

.method public putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 3

    .line 35
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/VideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/loader/VideoListLoader;->mVideoCategory:Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-virtual {v2}, Lcom/synology/dsvideo/Common$VideoCategory;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p1}, Lcom/synology/dsvideo/CacheManager;->putVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
