.class public Lcom/synology/dsvideo/ui/VideoDetailsFragment;
.super Landroid/support/v17/leanback/app/DetailsSupportFragment;
.source "VideoDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;
    }
.end annotation


# static fields
.field private static final ACTION_COLLECTION:I = 0x3

.field private static final ACTION_PLAY:I = 0x1

.field private static final ACTION_SETTING:I = 0x2

.field private static final ACTION_SET_WATCH_STATUS:I = 0x4

.field private static final NO_NOTIFICATION:I = -0x1

.field public static final REQUEST_CODE_COLLECTION:I = 0x62

.field public static final REQUEST_CODE_FILE_SETTING:I = 0x61


# instance fields
.field private mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

.field private mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mCastRow:Landroid/support/v17/leanback/widget/ListRow;

.field private mCollectionId:Ljava/lang/String;

.field private mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

.field private mGlobalSearchVideoId:I

.field private mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

.field private mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

.field private mPosterUrl:Ljava/lang/String;

.field private mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mRelatedVideoRow:Landroid/support/v17/leanback/widget/ListRow;

.field private mTVShowId:Ljava/lang/String;

.field private mVideo:Lcom/synology/dsvideo/model/VideoItem;

.field private mVideoId:Ljava/lang/String;

.field private mVideoType:Ljava/lang/String;

.field private mWatchStatusAction:Landroid/support/v17/leanback/widget/Action;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Landroid/support/v17/leanback/app/DetailsSupportFragment;-><init>()V

    const/4 v0, 0x2

    .line 92
    iput v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mGlobalSearchVideoId:I

    .line 112
    new-instance v0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->updateVideoItem(Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mTVShowId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/DetailsOverviewRow;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ListRow;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mRelatedVideoRow:Landroid/support/v17/leanback/widget/ListRow;

    return-object p0
.end method

.method static synthetic access$702(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Landroid/support/v17/leanback/widget/ListRow;)Landroid/support/v17/leanback/widget/ListRow;
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mRelatedVideoRow:Landroid/support/v17/leanback/widget/ListRow;

    return-object p1
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mCollectionId:Ljava/lang/String;

    return-object p0
.end method

.method private getRelatedVideos()V
    .locals 2

    .line 371
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mRelatedVideoRow:Landroid/support/v17/leanback/widget/ListRow;

    if-eqz v0, :cond_0

    .line 372
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->remove(Ljava/lang/Object;)Z

    .line 374
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$5;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->getRelatedVideos(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V

    return-void
.end method

.method private getVideoInfo(Z)V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V

    return-void
.end method

.method private hasGlobalSearchIntent()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method private loadPoster()V
    .locals 3

    .line 320
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPosterUrl:Ljava/lang/String;

    .line 322
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 323
    invoke-virtual {v1}, Lcom/bumptech/glide/request/RequestOptions;->dontAnimate()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v2, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 324
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v1}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    const v2, 0x7f080066

    .line 325
    invoke-virtual {v1, v2}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    .line 326
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method

.method private refresh(Z)V
    .locals 0

    .line 209
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getVideoInfo(Z)V

    return-void
.end method

.method private removeNotification(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 154
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "notification"

    .line 155
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 156
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_0
    return-void
.end method

.method private setupAdapter()V
    .locals 5

    .line 228
    new-instance v0, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;

    new-instance v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;-><init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;)V

    new-instance v2, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;

    iget-object v3, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    invoke-direct {v2, v3}, Lcom/synology/dsvideo/presenter/VideoDetailsLogoPresenter;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;-><init>(Landroid/support/v17/leanback/widget/Presenter;Landroid/support/v17/leanback/widget/DetailsOverviewLogoPresenter;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060037

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 232
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;->setBackgroundColor(I)V

    const/4 v1, 0x0

    .line 234
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;->setInitialState(I)V

    .line 237
    new-instance v2, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    invoke-direct {v2}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;-><init>()V

    iput-object v2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    .line 238
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    const-string v4, "hero"

    invoke-virtual {v2, v3, v4}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;->setSharedElementEnterTransition(Landroid/app/Activity;Ljava/lang/String;)V

    .line 240
    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mHelper:Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewSharedElementHelper;

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;->setListener(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$Listener;)V

    .line 241
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;->setParticipatingEntranceTransition(Z)V

    .line 242
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->prepareEntranceTransition()V

    .line 244
    new-instance v1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$3;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/presenter/VideoFullWidthDetailsOverviewRowPresenter;->setOnActionClickedListener(Landroid/support/v17/leanback/widget/OnActionClickedListener;)V

    .line 295
    new-instance v1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 296
    const-class v2, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    invoke-virtual {v1, v2, v0}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 297
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    const-class v1, Landroid/support/v17/leanback/widget/ListRow;

    new-instance v2, Lcom/synology/dsvideo/presenter/RelatedVideoListRowPresenter;

    invoke-direct {v2}, Lcom/synology/dsvideo/presenter/RelatedVideoListRowPresenter;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 298
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    const-class v1, Lcom/synology/dsvideo/ui/widget/CastListRow;

    new-instance v2, Lcom/synology/dsvideo/presenter/CastListRowPresenter;

    invoke-direct {v2}, Lcom/synology/dsvideo/presenter/CastListRowPresenter;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 299
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 300
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    return-void
.end method

.method private setupCastListRow()V
    .locals 9

    .line 342
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mCastRow:Landroid/support/v17/leanback/widget/ListRow;

    if-eqz v0, :cond_0

    .line 343
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->remove(Ljava/lang/Object;)Z

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    const-string v1, "movie"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    const-string v1, "tvshow_episode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 346
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 347
    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v1

    .line 348
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getDirectors()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 350
    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v2, v5

    .line 351
    new-instance v7, Lcom/synology/dsvideo/model/CastItem;

    const-string v8, "director"

    invoke-direct {v7, v8, v6}, Lcom/synology/dsvideo/model/CastItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 354
    :cond_2
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getActors()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 356
    array-length v2, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 357
    new-instance v6, Lcom/synology/dsvideo/model/CastItem;

    const-string v7, "actor"

    invoke-direct {v6, v7, v5}, Lcom/synology/dsvideo/model/CastItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 360
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 361
    new-instance v1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v2, Lcom/synology/dsvideo/presenter/CastPresenter;

    invoke-direct {v2}, Lcom/synology/dsvideo/presenter/CastPresenter;-><init>()V

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    .line 362
    invoke-virtual {v1, v3, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 363
    new-instance v0, Landroid/support/v17/leanback/widget/HeaderItem;

    const v2, 0x7f10002a

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 364
    new-instance v2, Lcom/synology/dsvideo/ui/widget/CastListRow;

    invoke-direct {v2, v0, v1}, Lcom/synology/dsvideo/ui/widget/CastListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    iput-object v2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mCastRow:Landroid/support/v17/leanback/widget/ListRow;

    .line 365
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private setupDetailsOverviewRow()V
    .locals 5

    .line 304
    new-instance v0, Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    .line 305
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->loadPoster()V

    .line 307
    new-instance v0, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    .line 308
    new-instance v0, Landroid/support/v17/leanback/widget/Action;

    const-wide/16 v1, 0x4

    invoke-direct {v0, v1, v2}, Landroid/support/v17/leanback/widget/Action;-><init>(J)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mWatchStatusAction:Landroid/support/v17/leanback/widget/Action;

    .line 310
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    new-instance v1, Landroid/support/v17/leanback/widget/Action;

    const v2, 0x7f10010c

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x1

    invoke-direct {v1, v3, v4, v2}, Landroid/support/v17/leanback/widget/Action;-><init>(JLjava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    .line 311
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    new-instance v1, Landroid/support/v17/leanback/widget/Action;

    const v2, 0x7f10012e

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x2

    invoke-direct {v1, v3, v4, v2}, Landroid/support/v17/leanback/widget/Action;-><init>(JLjava/lang/CharSequence;)V

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    .line 312
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    new-instance v1, Landroid/support/v17/leanback/widget/Action;

    const v2, 0x7f100110

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x3

    invoke-direct {v1, v3, v4, v2}, Landroid/support/v17/leanback/widget/Action;-><init>(JLjava/lang/CharSequence;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    .line 313
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mWatchStatusAction:Landroid/support/v17/leanback/widget/Action;

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->set(ILjava/lang/Object;)V

    .line 314
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->setActionsAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 316
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    return-void
.end method

.method private updateVideoItem(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    .line 397
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideo:Lcom/synology/dsvideo/model/VideoItem;

    if-eq v0, p1, :cond_0

    .line 398
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideo:Lcom/synology/dsvideo/model/VideoItem;

    .line 399
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPosterUrl:Ljava/lang/String;

    .line 400
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mDetailsRow:Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->setItem(Ljava/lang/Object;)V

    .line 401
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getRelatedVideos()V

    .line 402
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setupCastListRow()V

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 408
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->loadPoster()V

    .line 409
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->updateWatchStatusAction()V

    return-void
.end method

.method private updateWatchStatusAction()V
    .locals 3

    .line 413
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->isWatched()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mWatchStatusAction:Landroid/support/v17/leanback/widget/Action;

    const v1, 0x7f1000f0

    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/Action;->setLabel1(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 416
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mWatchStatusAction:Landroid/support/v17/leanback/widget/Action;

    const v1, 0x7f1000f1

    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/Action;->setLabel1(Ljava/lang/CharSequence;)V

    .line 418
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mActionAdapter:Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->size()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/SparseArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 423
    invoke-super {p0, p1, p2, p3}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onActivityResult(IILandroid/content/Intent;)V

    if-nez p3, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x62

    if-ne p1, v0, :cond_1

    const-string v0, "refresh"

    .line 428
    invoke-virtual {p3, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 429
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V

    .line 439
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/dsvideo/PlayControlHelper;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 123
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onCreate(Landroid/os/Bundle;)V

    .line 125
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 127
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "video_id"

    .line 128
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoId:Ljava/lang/String;

    const-string v0, "video_type"

    .line 129
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    const-string v0, "tvshow_id"

    .line 130
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mTVShowId:Ljava/lang/String;

    const-string v0, "collection_id"

    .line 131
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mCollectionId:Ljava/lang/String;

    const-string v0, "poster_url"

    .line 132
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPosterUrl:Ljava/lang/String;

    .line 134
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoId:Ljava/lang/String;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mVideoType:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mTVShowId:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mCollectionId:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->createInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 135
    invoke-virtual {p1, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    .line 137
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setupAdapter()V

    .line 138
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setupDetailsOverviewRow()V

    .line 139
    new-instance p1, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/BaseOnItemViewClickedListener;)V

    const/4 p1, 0x0

    .line 140
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->refresh(Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 184
    invoke-super {p0}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onDestroy()V

    .line 185
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->clearTasks()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 172
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 173
    invoke-super {p0}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onPause()V

    return-void
.end method

.method public onReadMore(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    .line 444
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 445
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object p1

    .line 446
    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/SummaryDetailDialog;->newInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/ui/SummaryDetailDialog;

    move-result-object p1

    .line 447
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/SummaryDetailDialog;

    const-string v1, "SummaryDetailDialog"

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/ui/SummaryDetailDialog;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 162
    invoke-super {p0}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onResume()V

    .line 163
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    .line 164
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->updateVideoItem(Lcom/synology/dsvideo/model/VideoItem;)V

    .line 167
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "action_update_view"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->release()V

    .line 179
    invoke-super {p0}, Landroid/support/v17/leanback/app/DetailsSupportFragment;->onStop()V

    return-void
.end method
