.class public abstract Lcom/synology/dsvideo/loader/ItemListLoader;
.super Ljava/lang/Object;
.source "ItemListLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/synology/dsvideo/model/GeneralItems;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final LIMIT_PER_FETCH:I = 0x64


# instance fields
.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mContentTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "TT;>;"
        }
    .end annotation
.end field

.field private mIsLoading:Z

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mTotal:I

.field private mTotalLoaded:I


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/vo/Library;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mIsLoading:Z

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    .line 23
    iput-object p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 24
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    return-void
.end method

.method static synthetic access$002(Lcom/synology/dsvideo/loader/ItemListLoader;Z)Z
    .locals 0

    .line 13
    iput-boolean p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mIsLoading:Z

    return p1
.end method

.method static synthetic access$102(Lcom/synology/dsvideo/loader/ItemListLoader;I)I
    .locals 0

    .line 13
    iput p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotal:I

    return p1
.end method

.method static synthetic access$202(Lcom/synology/dsvideo/loader/ItemListLoader;I)I
    .locals 0

    .line 13
    iput p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotalLoaded:I

    return p1
.end method


# virtual methods
.method public abort()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_0
    return-void
.end method

.method public abstract clearCache()V
.end method

.method public getCacheManager()Lcom/synology/dsvideo/CacheManager;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    return-object v0
.end method

.method public getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object v0
.end method

.method public abstract getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public isLoading()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mIsLoading:Z

    return v0
.end method

.method public loadMore(Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 83
    iget v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotalLoaded:I

    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadVideoList(ILcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method protected loadVideoList(ILcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 45
    iget-boolean v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mIsLoading:Z

    if-eqz v0, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/ItemListLoader;->getVideoCache()Lcom/synology/dsvideo/model/GeneralItems;

    move-result-object v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    .line 50
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/GeneralItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotalLoaded:I

    .line 51
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/GeneralItems;->getTotal()I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotal:I

    .line 52
    invoke-interface {p2, v0}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mIsLoading:Z

    .line 56
    new-instance v1, Lcom/synology/dsvideo/loader/ItemListLoader$1;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/synology/dsvideo/loader/ItemListLoader$1;-><init>(Lcom/synology/dsvideo/loader/ItemListLoader;ILcom/synology/dsvideo/model/GeneralItems;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    const/16 p2, 0x64

    invoke-virtual {p0, p1, p2, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    return-void
.end method

.method protected abstract loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "TT;>;)",
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "TT;>;"
        }
    .end annotation
.end method

.method public needLoadMore()Z
    .locals 2

    .line 96
    iget v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotalLoaded:I

    iget v1, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotal:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract putVideoCache(Lcom/synology/dsvideo/model/GeneralItems;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

.method public refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/synology/dsvideo/loader/OnItemListLoadListener<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotalLoaded:I

    .line 37
    iput v0, p0, Lcom/synology/dsvideo/loader/ItemListLoader;->mTotal:I

    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/synology/dsvideo/loader/ItemListLoader;->clearCache()V

    .line 41
    :cond_0
    invoke-virtual {p0, v0, p2}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadVideoList(ILcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method
