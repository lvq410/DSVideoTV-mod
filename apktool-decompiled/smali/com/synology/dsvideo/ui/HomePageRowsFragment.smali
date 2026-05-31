.class public Lcom/synology/dsvideo/ui/HomePageRowsFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
.source "HomePageRowsFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewSelectedListener;,
        Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;
    }
.end annotation


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mBackgroundURI:Ljava/lang/String;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private final mSDF:Ljava/text/SimpleDateFormat;

.field private mTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/LibraryListVo;",
            ">;"
        }
    .end annotation
.end field

.field private mTimeTickReceiver:Landroid/content/BroadcastReceiver;

.field private mVideoAdapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoTasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/sylib/net/NetworkTask;",
            ">;"
        }
    .end annotation
.end field

.field private mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 50
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;-><init>()V

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoTasks:Ljava/util/List;

    .line 60
    new-instance v0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$1;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 65
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mSDF:Ljava/text/SimpleDateFormat;

    .line 66
    new-instance v0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$2;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTimeTickReceiver:Landroid/content/BroadcastReceiver;

    .line 312
    new-instance v0, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    invoke-direct {v0, p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->notifyDataChanged()V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Ljava/text/SimpleDateFormat;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mSDF:Ljava/text/SimpleDateFormat;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->updateLibraryTitle(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)Lcom/synology/dsvideo/CacheManager;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    return-object p0
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->onLoadHomeLibraries(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->onLoadLibraryVideos(Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method

.method private addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 5

    .line 187
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 188
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100190

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    const-string v4, "movie"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100192

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "tvshow"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f10018f

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "home_video"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100191

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "tv_record"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 193
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->onLoadHomeLibraries(Ljava/util/List;)V

    return-void
.end method

.method private cancelAllVideoTasks()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoTasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/net/NetworkTask;

    .line 155
    invoke-virtual {v1}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoTasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private loadCustomLibraries()V
    .locals 3

    .line 161
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 162
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 164
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 165
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void

    .line 168
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$3;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    .line 173
    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$4;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 179
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$5;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 183
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private loadHomeLibraries()V
    .locals 3

    .line 197
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 200
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->cancelAllVideoTasks()V

    .line 201
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 203
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 204
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->onLoadHomeLibraries(Ljava/util/List;)V

    goto :goto_0

    .line 206
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$6;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    .line 211
    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$7;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 218
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$8;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$8;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 230
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method private loadVideos(Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)Lcom/synology/sylib/net/NetworkTask;
    .locals 2

    .line 277
    new-instance v0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$9;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;)V

    .line 282
    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$10;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 288
    new-instance p1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V

    invoke-virtual {v0, p1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 300
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v0
.end method

.method private notifyDataChanged()V
    .locals 4

    .line 134
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoAdapters:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 135
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;

    const/4 v2, 0x0

    .line 136
    invoke-virtual {v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;->size()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;->notifyArrayItemRangeChanged(II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onLoadHomeLibraries(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;)V"
        }
    .end annotation

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoAdapters:Ljava/util/List;

    .line 258
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/Library;

    .line 259
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 262
    :cond_0
    new-instance v1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;

    invoke-direct {v1, p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$HomePageVideoAdapter;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/model/vo/Library;)V

    .line 263
    iget-object v2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoAdapters:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    new-instance v2, Landroid/support/v17/leanback/widget/HeaderItem;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 265
    new-instance v3, Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {v3, v2, v1}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 266
    iget-object v2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 267
    iget-object v2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v2, v0}, Lcom/synology/dsvideo/CacheManager;->getHomeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 268
    iget-object v2, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v2, v0}, Lcom/synology/dsvideo/CacheManager;->getHomeVideoListCache(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/VideoItems;

    move-result-object v0

    invoke-direct {p0, v1, v3, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->onLoadLibraryVideos(Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;Lcom/synology/dsvideo/model/VideoItems;)V

    goto :goto_0

    .line 270
    :cond_1
    invoke-direct {p0, v0, v1, v3}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadVideos(Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)Lcom/synology/sylib/net/NetworkTask;

    move-result-object v0

    .line 271
    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mVideoTasks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private onLoadLibraryVideos(Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 1

    .line 305
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 p2, 0x0

    .line 306
    invoke-virtual {p3}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    goto :goto_0

    .line 308
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method private refresh(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 143
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {p1}, Lcom/synology/dsvideo/CacheManager;->clearHomePageLibraries()V

    .line 144
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {p1}, Lcom/synology/dsvideo/CacheManager;->clearHomeVideoListCache()V

    .line 146
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportLibraryV2()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 147
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadHomeLibraries()V

    goto :goto_0

    .line 149
    :cond_1
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadCustomLibraries()V

    :goto_0
    return-void
.end method

.method private updateLibraryTitle(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;)V"
        }
    .end annotation

    .line 235
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/Library;

    .line 236
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getVideoType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v2, "tv_record"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x3

    goto :goto_1

    :sswitch_1
    const-string v2, "home_video"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x2

    goto :goto_1

    :sswitch_2
    const-string v2, "movie"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x1

    goto :goto_1

    :sswitch_3
    const-string v2, "tvshow"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    :goto_1
    packed-switch v3, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v1, 0x7f100191

    .line 250
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    const v1, 0x7f10018f

    .line 247
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_2
    const v1, 0x7f100190

    .line 241
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_3
    const v1, 0x7f100192

    .line 244
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/vo/Library;->setTitle(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x33592781 -> :sswitch_3
        0x6343f30 -> :sswitch_2
        0x4a04091b -> :sswitch_1
        0x7a8364ae -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getLayoutResourceId()I
    .locals 1

    const v0, 0x7f0c0031

    return v0
.end method

.method public getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;
    .locals 1

    .line 316
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 75
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onCreate(Landroid/os/Bundle;)V

    .line 76
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 77
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 78
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 79
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 80
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 81
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    move-result-object p1

    # [MOD] null 检查
    if-eqz p1, :cond_mod_skip_title
    invoke-virtual {p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;->getFragmentHost()Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;

    move-result-object p1

    if-eqz p1, :cond_mod_skip_title
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;->showTitleView(Z)V
    goto :cond_mod_title_done
    :cond_mod_skip_title
    const/4 v0, 0x0
    :cond_mod_title_done

    .line 82
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->refresh(Z)V

    .line 83
    new-instance p1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/ui/HomePageRowsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 84
    new-instance p1, Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewSelectedListener;

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;Lcom/synology/dsvideo/ui/HomePageRowsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 126
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onDestroy()V

    .line 127
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 130
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->cancelAllVideoTasks()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 113
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onPause()V

    .line 114
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 115
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTimeTickReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 101
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onResume()V

    # [MOD] 排序设置变更后刷新主页
    sget-boolean v0, Lcom/synology/dsvideo/Common;->sHomePageSortChanged:Z
    if-eqz v0, :cond_mod_no_sort_change
    const/4 v0, 0x0
    sput-boolean v0, Lcom/synology/dsvideo/Common;->sHomePageSortChanged:Z
    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->refresh(Z)V
    :cond_mod_no_sort_change

    .line 102
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundURI:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 103
    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 105
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->notifyDataChanged()V

    .line 106
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "action_update_view"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 108
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mTimeTickReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.TIME_TICK"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 109
    iget-object v0, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->mSDF:Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 120
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 92
    invoke-super {p0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getTitleHelper()Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->getTitleView()Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    .line 94
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f07007f

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 95
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f060046

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p2, "sans-serif-light"

    const/4 v0, 0x0

    .line 96
    invoke-static {p2, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method
