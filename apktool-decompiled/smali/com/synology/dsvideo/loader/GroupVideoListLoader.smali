.class public Lcom/synology/dsvideo/loader/GroupVideoListLoader;
.super Lcom/synology/dsvideo/loader/ItemListLoader;
.source "GroupVideoListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/loader/ItemListLoader<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# static fields
.field private static mgroupTitle:Ljava/lang/String;

.field private static mgroupType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    .line 21
    sput-object p2, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupTitle:Ljava/lang/String;

    .line 22
    sput-object p3, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupType:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 16
    sget-object v0, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupTitle:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public clearCache()V
    .locals 4

    .line 26
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupType:Ljava/lang/String;

    sget-object v3, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/CacheManager;->removeGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .locals 1

    .line 16
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getVideoCache()Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    return-object v0
.end method

.method public getVideoCache()Lcom/synology/dsvideo/model/VideoItems;
    .locals 4

    .line 31
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupType:Ljava/lang/String;

    sget-object v3, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/CacheManager;->getGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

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

    .line 41
    new-instance v0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/dsvideo/loader/GroupVideoListLoader$1;-><init>(Lcom/synology/dsvideo/loader/GroupVideoListLoader;II)V

    .line 47
    new-instance p1, Lcom/synology/dsvideo/loader/GroupVideoListLoader$2;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/GroupVideoListLoader$2;-><init>(Lcom/synology/dsvideo/loader/GroupVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 53
    new-instance p1, Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;

    invoke-direct {p1, p0, p3}, Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;-><init>(Lcom/synology/dsvideo/loader/GroupVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 61
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method public bridge synthetic putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .locals 0

    .line 16
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method

.method public putVideoCache(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 4

    .line 36
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getCacheManager()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v1

    sget-object v2, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupType:Ljava/lang/String;

    sget-object v3, Lcom/synology/dsvideo/loader/GroupVideoListLoader;->mgroupTitle:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/synology/dsvideo/CacheManager;->putGroupVideoListCache(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
