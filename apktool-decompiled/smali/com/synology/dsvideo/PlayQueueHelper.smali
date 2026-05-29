.class public Lcom/synology/dsvideo/PlayQueueHelper;
.super Ljava/lang/Object;
.source "PlayQueueHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;
    }
.end annotation


# static fields
.field public static final INDEX_NONE:I = -0x1


# instance fields
.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mCollectionId:Ljava/lang/String;

.field private mCurrentPlayIndex:I

.field private mListener:Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;

.field private mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/VideoItems;",
            ">;"
        }
    .end annotation
.end field

.field private mPlayQueueVideos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation
.end field

.field private mTVShowId:Ljava/lang/String;

.field private mVideoItem:Lcom/synology/dsvideo/model/VideoItem;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/model/VideoItem;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCurrentPlayIndex:I

    .line 33
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 34
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 35
    iput-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    .line 36
    iput-object p2, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mTVShowId:Ljava/lang/String;

    .line 37
    iput-object p3, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCollectionId:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/PlayQueueHelper;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/PlayQueueHelper;)Ljava/lang/String;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mTVShowId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/PlayQueueHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/PlayQueueHelper;Ljava/util/List;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/PlayQueueHelper;->onVideoLoaded(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/PlayQueueHelper;)Ljava/lang/String;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCollectionId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/PlayQueueHelper;)Lcom/synology/dsvideo/CacheManager;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    return-object p0
.end method

.method private getTVShowEpisodes()V
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 53
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/PlayQueueHelper$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayQueueHelper$1;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 58
    new-instance v1, Lcom/synology/dsvideo/PlayQueueHelper$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayQueueHelper$2;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 63
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayQueueHelper$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayQueueHelper$3;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 67
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private loadCollectionVideos()V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCollectionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 86
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCollectionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/CacheManager;->getCollectionVideoListCache(Ljava/lang/String;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/PlayQueueHelper;->onVideoLoaded(Ljava/util/List;)V

    goto :goto_0

    .line 88
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/PlayQueueHelper$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayQueueHelper$4;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 93
    new-instance v1, Lcom/synology/dsvideo/PlayQueueHelper$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayQueueHelper$5;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 99
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/PlayQueueHelper$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayQueueHelper$6;-><init>(Lcom/synology/dsvideo/PlayQueueHelper;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mLoadVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method private onVideoLoaded(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    .line 109
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->initCurrentPlayIndex()V

    .line 110
    iget-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mListener:Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;

    if-eqz p1, :cond_0

    .line 111
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    invoke-interface {p1, v0}, Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;->onVideoLoaded(Ljava/util/List;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getCurrentPlayIndex()I
    .locals 1

    .line 120
    iget v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCurrentPlayIndex:I

    return v0
.end method

.method public getNextPlayIndex()I
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideos()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getCurrentPlayIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 140
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideos()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getPreviousPlayIndex()I
    .locals 1

    .line 147
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getVideos()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getCurrentPlayIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public getVideoItem(I)Lcom/synology/dsvideo/model/VideoItem;
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    if-ltz p1, :cond_2

    .line 131
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    goto :goto_0

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    return-object p1

    :cond_2
    :goto_0
    return-object v1
.end method

.method public getVideos()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    return-object v0
.end method

.method public hasNextVideo()Z
    .locals 2

    .line 157
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getNextPlayIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasPreviousVideo()Z
    .locals 2

    .line 161
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getPreviousPlayIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public initCurrentPlayIndex()V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 72
    :goto_0
    iget-object v1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 73
    iget-object v1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mPlayQueueVideos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    iput v0, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCurrentPlayIndex:I

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public loadPlayQueueVideos(Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mListener:Lcom/synology/dsvideo/PlayQueueHelper$VideoLoadListener;

    .line 42
    iget-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mTVShowId:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 43
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->getTVShowEpisodes()V

    goto :goto_0

    .line 44
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCollectionId:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 45
    invoke-direct {p0}, Lcom/synology/dsvideo/PlayQueueHelper;->loadCollectionVideos()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setCurrentPlayIndex(I)V
    .locals 0

    .line 124
    iput p1, p0, Lcom/synology/dsvideo/PlayQueueHelper;->mCurrentPlayIndex:I

    return-void
.end method
