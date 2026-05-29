.class public Lcom/synology/dsvideo/loader/GroupListLoader;
.super Lcom/synology/dsvideo/loader/ItemListLoader;
.source "GroupListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/loader/ItemListLoader<",
        "Lcom/synology/dsvideo/model/GroupItems;",
        ">;"
    }
.end annotation


# static fields
.field private static mgroupType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 20
    sput-object p2, Lcom/synology/dsvideo/loader/GroupListLoader;->mgroupType:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Lcom/synology/dsvideo/loader/GroupListLoader;->mgroupType:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public clearCache()V
    .locals 3

    .line 24
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupListLoader;->mgroupType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->removeGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .locals 1

    .line 16
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getVideoCache()Lcom/synology/dsvideo/model/GroupItems;

    move-result-object v0

    return-object v0
.end method

.method public getVideoCache()Lcom/synology/dsvideo/model/GroupItems;
    .locals 3

    .line 29
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupListLoader;->mgroupType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->getGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItems;

    move-result-object v0

    return-object v0
.end method

.method protected loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "Lcom/synology/dsvideo/model/GroupItems;",
            ">;)",
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/GroupItems;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Lcom/synology/dsvideo/loader/GroupListLoader$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/loader/GroupListLoader$1;-><init>(Lcom/synology/dsvideo/loader/GroupListLoader;II)V

    .line 45
    new-instance p1, Lcom/synology/dsvideo/loader/GroupListLoader$2;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/GroupListLoader$2;-><init>(Lcom/synology/dsvideo/loader/GroupListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 51
    new-instance p1, Lcom/synology/dsvideo/loader/GroupListLoader$3;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/GroupListLoader$3;-><init>(Lcom/synology/dsvideo/loader/GroupListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 59
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method public bridge synthetic putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 0

    .line 16
    check-cast p1, Lcom/synology/dsvideo/model/GroupItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/GroupListLoader;->putVideoCache(Lcom/synology/dsvideo/model/GroupItems;)V

    return-void
.end method

.method public putVideoCache(Lcom/synology/dsvideo/model/GroupItems;)V
    .locals 3

    .line 34
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupListLoader;->mgroupType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/synology/dsvideo/CacheManager;->putGroupListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Lcom/synology/dsvideo/model/GroupItems;)V

    return-void
.end method
