.class public Lcom/synology/dsvideo/loader/FolderListLoader;
.super Lcom/synology/dsvideo/loader/ItemListLoader;
.source "FolderListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/loader/ItemListLoader<",
        "Lcom/synology/dsvideo/model/FolderItems;",
        ">;"
    }
.end annotation


# static fields
.field private static mCollectionID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 22
    sput-object p2, Lcom/synology/dsvideo/loader/FolderListLoader;->mCollectionID:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 17
    sget-object v0, Lcom/synology/dsvideo/loader/FolderListLoader;->mCollectionID:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public clearCache()V
    .locals 3

    .line 27
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/FolderListLoader;->mCollectionID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->removeFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    return-void
.end method

.method public getVideoCache()Lcom/synology/dsvideo/model/FolderItems;
    .locals 3

    .line 32
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/FolderListLoader;->mCollectionID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->getFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/FolderItems;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getVideoCache()Lcom/synology/dsvideo/model/FolderItems;

    move-result-object v0

    return-object v0
.end method

.method protected loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "Lcom/synology/dsvideo/model/FolderItems;",
            ">;)",
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/FolderItems;",
            ">;"
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/synology/dsvideo/loader/FolderListLoader$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/loader/FolderListLoader$1;-><init>(Lcom/synology/dsvideo/loader/FolderListLoader;II)V

    .line 47
    new-instance p1, Lcom/synology/dsvideo/loader/FolderListLoader$2;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/FolderListLoader$2;-><init>(Lcom/synology/dsvideo/loader/FolderListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 53
    new-instance p1, Lcom/synology/dsvideo/loader/FolderListLoader$3;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/FolderListLoader$3;-><init>(Lcom/synology/dsvideo/loader/FolderListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 61
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method public putVideoCache(Lcom/synology/dsvideo/model/FolderItems;)V
    .locals 3

    .line 37
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/FolderListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/FolderListLoader;->mCollectionID:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/synology/dsvideo/CacheManager;->addFolderContentCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/FolderItems;)V

    return-void
.end method

.method public bridge synthetic putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 0

    .line 17
    check-cast p1, Lcom/synology/dsvideo/model/FolderItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/FolderListLoader;->putVideoCache(Lcom/synology/dsvideo/model/FolderItems;)V

    return-void
.end method
