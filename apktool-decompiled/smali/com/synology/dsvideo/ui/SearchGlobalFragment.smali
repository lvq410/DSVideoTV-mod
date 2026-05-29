.class public Lcom/synology/dsvideo/ui/SearchGlobalFragment;
.super Landroid/support/v17/leanback/app/SearchSupportFragment;
.source "SearchGlobalFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/SearchSupportFragment$SearchResultProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final CORE_POOL_SIZE:I

.field private static final CPU_COUNT:I

.field private static final DEBUG:Z = false

.field private static final FINISH_ON_RECOGNIZER_CANCELED:Z = true

.field private static final KEEP_ALIVE:I = 0x1

.field private static final MAXIMUM_POOL_SIZE:I

.field private static final REQUEST_SPEECH:I = 0x10

.field private static final TAG:Ljava/lang/String; = "SearchGlobalFragment"

.field private static final sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final sThreadFactory:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mBackgroundURI:Ljava/lang/String;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final mHandler:Landroid/os/Handler;

.field private mLibraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;"
        }
    .end annotation
.end field

.field private mQuery:Ljava/lang/String;

.field private mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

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


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 88
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->CPU_COUNT:I

    add-int/lit8 v1, v0, 0x1

    .line 89
    sput v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->CORE_POOL_SIZE:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    .line 90
    sput v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->MAXIMUM_POOL_SIZE:I

    .line 104
    new-instance v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$1;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$1;-><init>()V

    sput-object v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 112
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;-><init>()V

    .line 93
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Lcom/synology/dsvideo/CacheManager;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Ljava/util/List;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setLibraries(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method private addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V
    .locals 5

    .line 288
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 291
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 292
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100190

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "0"

    const-string v4, "movie"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 293
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100192

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "tvshow"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f10018f

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "home_video"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const v2, 0x7f100191

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "tv_record"

    invoke-direct {v1, v3, v4, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 297
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setLibraries(Ljava/util/List;)V

    return-void
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .locals 2

    .line 228
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 230
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 229
    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private loadCustomLibraries()V
    .locals 3

    .line 254
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 255
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 257
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 258
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getLoadedLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->addFixLibraries(Lcom/synology/dsvideo/model/vo/LibraryListVo;)V

    return-void

    .line 261
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$3;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    .line 266
    new-instance v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$4;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 272
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$5;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 284
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private loadHomeLibraries()V
    .locals 3

    .line 301
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 302
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 304
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 305
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {v0}, Lcom/synology/dsvideo/CacheManager;->getHomePageLibraries()Lcom/synology/dsvideo/model/vo/LibraryListVo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/LibraryListVo;->getLibraries()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setLibraries(Ljava/util/List;)V

    goto :goto_0

    .line 307
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/ui/SearchGlobalFragment$6;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$6;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    .line 312
    new-instance v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$7;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 318
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$8;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$8;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 330
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method private loadLibraries()V
    .locals 1

    .line 246
    invoke-static {}, Lcom/synology/dsvideo/Utils;->supportLibraryV2()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadHomeLibraries()V

    goto :goto_0

    .line 249
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadCustomLibraries()V

    :goto_0
    return-void
.end method

.method private loadQuery(Ljava/lang/String;)V
    .locals 2

    .line 234
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "nil"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 235
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mQuery:Ljava/lang/String;

    .line 236
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mLibraries:Ljava/util/List;

    if-eqz p1, :cond_0

    .line 237
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/Library;

    .line 238
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mQuery:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/FilterData;->setKeyword(Ljava/lang/String;)V

    goto :goto_0

    .line 241
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadVideos()V

    :cond_1
    return-void
.end method

.method private loadVideos()V
    .locals 7

    .line 335
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 337
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 338
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 341
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->createExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 342
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 343
    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mLibraries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/Library;

    .line 344
    iget-object v3, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;

    invoke-direct {v4, p0, v2}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$9;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/model/vo/Library;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 350
    :cond_1
    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 352
    :try_start_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3c

    invoke-interface {v1, v3, v4, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 354
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 357
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 358
    iget-object v3, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mLibraries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/Library;

    .line 359
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/concurrent/Future;

    .line 361
    :try_start_1
    invoke-interface {v4}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/model/VideoItems;

    .line 362
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_2

    .line 363
    new-instance v5, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v6, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v6}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-direct {v5, v6}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    .line 364
    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v5, v1, v4}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 365
    new-instance v4, Landroid/support/v17/leanback/widget/HeaderItem;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 366
    new-instance v3, Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {v3, v4, v5}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 367
    iget-object v4, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v3

    .line 372
    invoke-virtual {v3}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_3

    :catch_2
    move-exception v3

    .line 370
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_2
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 3

    const-string v0, "tvshow"

    .line 399
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 400
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 402
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string v1, "video_id"

    .line 404
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "video_type"

    .line 405
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "poster_url"

    .line 406
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 408
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v1, "hero"

    .line 407
    invoke-static {p2, p1, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 410
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 411
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private setLibraries(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;)V"
        }
    .end annotation

    .line 378
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 379
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/Library;

    .line 380
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->initFilterData()V

    goto :goto_0

    .line 382
    :cond_0
    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mLibraries:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final createExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 9

    .line 115
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget v1, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->CORE_POOL_SIZE:I

    sget v2, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->MAXIMUM_POOL_SIZE:I

    const-wide/16 v3, 0x1

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v6, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    sget-object v7, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    return-object v8
.end method

.method public getResultsAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object v0
.end method

.method public hasResults()Z
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-eq p2, p1, :cond_2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 192
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->hasResults()Z

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    .line 184
    invoke-virtual {p0, p3, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setSearchQuery(Landroid/content/Intent;Z)V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 122
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onCreate(Landroid/os/Bundle;)V

    .line 123
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 124
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 125
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 126
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 128
    invoke-virtual {p0, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setSearchResultProvider(Landroid/support/v17/leanback/app/SearchSupportFragment$SearchResultProvider;)V

    .line 129
    new-instance p1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/ui/SearchGlobalFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 130
    new-instance p1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewSelectedListener;

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;Lcom/synology/dsvideo/ui/SearchGlobalFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    const-string p1, "android.permission.RECORD_AUDIO"

    .line 131
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->hasPermission(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 135
    new-instance p1, Lcom/synology/dsvideo/ui/SearchGlobalFragment$2;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment$2;-><init>(Lcom/synology/dsvideo/ui/SearchGlobalFragment;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->setSpeechRecognitionCallback(Landroid/support/v17/leanback/widget/SpeechRecognitionCallback;)V

    .line 146
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadLibraries()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 171
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onDestroy()V

    .line 172
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 173
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 175
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 152
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onPause()V

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    .line 219
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->loadQuery(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onResume()V
    .locals 3

    .line 157
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onResume()V

    .line 158
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundURI:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 159
    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchGlobalFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->release()V

    .line 166
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onStop()V

    return-void
.end method
