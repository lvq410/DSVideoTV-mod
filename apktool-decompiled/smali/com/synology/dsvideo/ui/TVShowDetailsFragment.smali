.class public Lcom/synology/dsvideo/ui/TVShowDetailsFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;
.source "TVShowDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/TVShowDetailsFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;
    }
.end annotation


# static fields
.field private static final NO_NOTIFICATION:I = -0x1


# instance fields
.field private mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

.field private mGlobalSearchVideoId:I

.field private mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

.field private mInfoTask:Lcom/synology/sylib/net/NetworkTask;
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

.field private mLastWatchId:Ljava/lang/String;

.field private mLastWatchSeason:I

.field private mPosterUrl:Ljava/lang/String;

.field private mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

.field private mRowAdapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/ArrayObjectAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoId:Ljava/lang/String;

.field private mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

.field private mVideoItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;-><init>()V

    const/4 v0, 0x2

    .line 84
    iput v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mGlobalSearchVideoId:I

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mRowAdapters:Ljava/util/List;

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setLastWatchId(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setupEpisodeRows(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mRowAdapters:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoType:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object p0
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)Lcom/synology/dsvideo/model/VideoItem;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    return-object p1
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Landroid/support/v17/leanback/widget/DetailsOverviewRow;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getTVShowEpisodes()V

    return-void
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Ljava/util/List;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$802(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoItems:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Ljava/util/List;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->findLastWatchVideo(Ljava/util/List;)V

    return-void
.end method

.method private findLastWatchVideo(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 278
    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchId:Ljava/lang/String;

    const/4 v0, -0x1

    .line 279
    iput v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchSeason:I

    .line 280
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 281
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getLastWatched()J

    move-result-wide v3

    cmp-long v5, v3, v0

    if-lez v5, :cond_0

    .line 282
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getLastWatched()J

    move-result-wide v0

    .line 283
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchId:Ljava/lang/String;

    .line 284
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getSeason()I

    move-result v2

    iput v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchSeason:I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getTVShowEpisodes()V
    .locals 3

    .line 217
    new-instance v0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$4;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    .line 222
    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$5;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 230
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$6;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 242
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getVideoInfo()V
    .locals 3

    .line 188
    new-instance v0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$1;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    .line 193
    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 201
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$3;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private hasGlobalSearchIntent()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private removeNotification(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "notification"

    .line 133
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 134
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_0
    return-void
.end method

.method private setLastWatchId(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    .line 291
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 292
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/VideoItem;->setLastWatchedId(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setupAdapter()V
    .locals 4

    .line 341
    new-instance v0, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;

    new-instance v1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;-><init>(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;)V

    new-instance v2, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;

    invoke-direct {v2}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$MovieDetailsOverviewLogoPresenter;-><init>()V

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;-><init>(Landroid/support/v17/leanback/widget/Presenter;Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;)V

    .line 346
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060037

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 345
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;->setBackgroundColor(I)V

    const/4 v1, 0x1

    .line 347
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;->setInitialState(I)V

    .line 350
    new-instance v1, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;-><init>()V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    .line 351
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-string v3, "hero"

    invoke-virtual {v1, v2, v3}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;->setSharedElementEnterTransition(Landroid/app/Activity;Ljava/lang/String;)V

    .line 353
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;->setListener(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$Listener;)V

    const/4 v1, 0x0

    .line 354
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/TVShowFullWidthDetailsOverviewRowPresenter;->setParticipatingEntranceTransition(Z)V

    .line 356
    new-instance v1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 357
    const-class v2, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    invoke-virtual {v1, v2, v0}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 358
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    const-class v1, Landroid/support/v17/leanback/widget/ListRow;

    new-instance v2, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v2}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 359
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 360
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    return-void
.end method

.method private setupDetailsOverviewRow()V
    .locals 3

    .line 409
    new-instance v0, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    .line 411
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroid/support/v4/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 412
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mPosterUrl:Ljava/lang/String;

    .line 413
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 414
    invoke-virtual {v1}, Lcom/bumptech/glide/request/RequestOptions;->dontAnimate()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 415
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    const v2, 0x7f080066

    .line 416
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$10;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$10;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    .line 417
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    .line 428
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    return-void
.end method

.method private setupEpisodeRows(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;)V"
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 298
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 299
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 300
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getSeason()I

    move-result v3

    .line 301
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 302
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 307
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 308
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mRowAdapters:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 309
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 310
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 311
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    if-lez v0, :cond_3

    .line 314
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f100127

    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "{0}"

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "( "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f10003e

    .line 315
    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " )"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    const v3, 0x7f100132

    .line 317
    invoke-virtual {p0, v3}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_2
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 320
    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 321
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/synology/dsvideo/model/VideoItem;

    .line 322
    invoke-virtual {v6}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    .line 327
    :goto_4
    new-instance v6, Landroid/support/v17/leanback/widget/HeaderItem;

    invoke-direct {v6, v3}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 328
    new-instance v3, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v7, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v7}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-direct {v3, v7}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    .line 329
    invoke-virtual {v3, v4, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 330
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mRowAdapters:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v7, Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {v7, v6, v3}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    invoke-virtual {v2, v7}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    .line 332
    iget v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mLastWatchSeason:I

    if-ne v0, v2, :cond_2

    .line 333
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getRowsFragment()Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    move-result-object v0

    iget-object v2, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    new-instance v3, Landroid/support/v17/leanback/widget/ListRowPresenter$SelectItemViewHolderTask;

    invoke-direct {v3, v5}, Landroid/support/v17/leanback/widget/ListRowPresenter$SelectItemViewHolderTask;-><init>(I)V

    invoke-virtual {v0, v2, v4, v3}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setSelectedPosition(IZLandroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V

    goto/16 :goto_1

    :cond_6
    return-void
.end method

.method private updateWatchRatio()V
    .locals 3

    .line 246
    new-instance v0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$7;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$7;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    .line 251
    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$8;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 269
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$9;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$9;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 273
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mInfoTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 105
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onCreate(Landroid/os/Bundle;)V

    .line 107
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 108
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 110
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "video_id"

    .line 111
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoId:Ljava/lang/String;

    const-string v0, "video_type"

    .line 112
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoType:Ljava/lang/String;

    const-string v0, "poster_url"

    .line 113
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mPosterUrl:Ljava/lang/String;

    .line 115
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setupAdapter()V

    .line 116
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setupDetailsOverviewRow()V

    .line 117
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getVideoInfo()V

    .line 118
    new-instance p1, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Lcom/synology/dsvideo/ui/TVShowDetailsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 156
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onDestroy()V

    return-void
.end method

.method public onReadMore(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    .line 161
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 162
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object p1

    .line 163
    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/SummaryDetailDialog;->newInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/ui/SummaryDetailDialog;

    move-result-object p1

    .line 164
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/SummaryDetailDialog;

    const-string v1, "SummaryDetailDialog"

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/ui/SummaryDetailDialog;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 8

    .line 140
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onResume()V

    .line 141
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mVideoItem:Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_0

    .line 142
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 143
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->updateWatchRatio()V

    :cond_0

    # [MOD] 检查 Common.sLastAutoPlayedVideoId，若设置则把焦点切到对应剧集
    sget-object v0, Lcom/synology/dsvideo/Common;->sLastAutoPlayedVideoId:Ljava/lang/String;
    if-eqz v0, :cond_focus_done

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    if-eqz v1, :cond_focus_done

    const/4 v2, 0x0    # row index

    :goto_row_loop
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I
    move-result v3
    if-ge v2, v3, :cond_focus_clear

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->get(I)Ljava/lang/Object;
    move-result-object v3

    instance-of v4, v3, Landroid/support/v17/leanback/widget/ListRow;
    if-eqz v4, :cond_next_row

    check-cast v3, Landroid/support/v17/leanback/widget/ListRow;
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ListRow;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    move-result-object v3

    const/4 v4, 0x0    # item index

    :goto_item_loop
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ObjectAdapter;->size()I
    move-result v5
    if-ge v4, v5, :cond_next_row

    invoke-virtual {v3, v4}, Landroid/support/v17/leanback/widget/ObjectAdapter;->get(I)Ljava/lang/Object;
    move-result-object v5

    instance-of v6, v5, Lcom/synology/dsvideo/model/VideoItem;
    if-eqz v6, :cond_next_item

    check-cast v5, Lcom/synology/dsvideo/model/VideoItem;
    invoke-virtual {v5}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :cond_next_item

    # 找到匹配：row=v2, item=v4
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getRowsFragment()Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
    move-result-object v5
    if-eqz v5, :cond_focus_clear

    new-instance v6, Landroid/support/v17/leanback/widget/ListRowPresenter$SelectItemViewHolderTask;
    invoke-direct {v6, v4}, Landroid/support/v17/leanback/widget/ListRowPresenter$SelectItemViewHolderTask;-><init>(I)V
    const/4 v7, 0x1
    invoke-virtual {v5, v2, v7, v6}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setSelectedPosition(IZLandroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V

    goto :cond_focus_clear

    :cond_next_item
    add-int/lit8 v4, v4, 0x1
    goto :goto_item_loop

    :cond_next_row
    add-int/lit8 v2, v2, 0x1
    goto :goto_row_loop

    :cond_focus_clear
    const/4 v0, 0x0
    sput-object v0, Lcom/synology/dsvideo/Common;->sLastAutoPlayedVideoId:Ljava/lang/String;

    :cond_focus_done
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->release()V

    .line 150
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onStop()V

    return-void
.end method
