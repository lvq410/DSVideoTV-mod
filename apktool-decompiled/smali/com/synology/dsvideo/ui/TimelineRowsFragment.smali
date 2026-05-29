.class public Lcom/synology/dsvideo/ui/TimelineRowsFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
.source "TimelineRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final GROUP_MIN_SIZE:I = 0x5


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mBackgroundURI:Ljava/lang/String;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;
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

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mTimelineItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/TimelineItem;",
            ">;"
        }
    .end annotation
.end field

.field private mTimelineTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/TimelineVo;",
            ">;"
        }
    .end annotation
.end field

.field private mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

.field private mVideoAdapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/ArrayObjectAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/dsvideo/model/VideoItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;-><init>()V

    .line 63
    new-instance v0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->notifyDataChanged()V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/model/vo/Library;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/util/List;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->grouping(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mergeData()V

    return-void
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Ljava/util/Map;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$702(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoMap:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method private grouping(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;",
            ">;)V"
        }
    .end annotation

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 218
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 219
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;

    .line 220
    iget-object v3, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v1, :cond_0

    .line 222
    new-instance v3, Lcom/synology/dsvideo/model/TimelineItem;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->getDate()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/synology/dsvideo/model/TimelineItem;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->getIds()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/synology/dsvideo/model/TimelineItem;->addIds(Ljava/util/List;)V

    .line 224
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 230
    :cond_0
    iget-object v3, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/TimelineItem;

    .line 231
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/TimelineItem;->getGroupSize()I

    move-result v4

    const/4 v5, 0x5

    if-ge v4, v5, :cond_1

    .line 232
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->getDate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/TimelineItem;->getEndDate()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/synology/dsvideo/Utils;->sameMonth(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 234
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->getDate()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/model/TimelineItem;->setStartDate(Ljava/lang/String;)V

    .line 235
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/TimelineVo$Timeline;->getIds()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/synology/dsvideo/model/TimelineItem;->addIds(Ljava/util/List;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private loadHomeVideoTimeline()V
    .locals 3

    .line 166
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 167
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 169
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$2;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineTask:Lcom/synology/sylib/net/NetworkTask;

    .line 174
    new-instance v1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$3;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 180
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$4;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 184
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private loadHomeVideos()V
    .locals 3

    .line 188
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 191
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$5;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;

    .line 196
    new-instance v1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 206
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$7;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 210
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private mergeData()V
    .locals 5

    .line 245
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoMap:Ljava/util/Map;

    if-nez v1, :cond_0

    goto :goto_2

    .line 248
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/TimelineItem;

    .line 249
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/TimelineItem;->getIds()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 250
    iget-object v4, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoMap:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/VideoItem;

    invoke-virtual {v1, v3}, Lcom/synology/dsvideo/model/TimelineItem;->addVideo(Lcom/synology/dsvideo/model/VideoItem;)V

    goto :goto_1

    .line 253
    :cond_1
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/TimelineItem;->getVideos()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/synology/dsvideo/ui/TimelineRowsFragment$8;

    invoke-direct {v2, p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$8;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 268
    :cond_2
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CacheManager;->putTimelineItemCache(Ljava/lang/String;Ljava/util/List;)V

    .line 269
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->onDataLoaded()V

    :cond_3
    :goto_2
    return-void
.end method

.method public static newInstance(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/ui/TimelineRowsFragment;
    .locals 2

    .line 71
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "library"

    .line 72
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 73
    new-instance p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;-><init>()V

    .line 74
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private notifyDataChanged()V
    .locals 4

    .line 144
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoAdapters:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 145
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    const/4 v2, 0x0

    .line 146
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onDataLoaded()V
    .locals 5

    .line 273
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 274
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->showEmptyView()V

    goto :goto_0

    .line 276
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->showMainView()V

    .line 278
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoAdapters:Ljava/util/List;

    .line 279
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/TimelineItem;

    .line 280
    new-instance v2, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v3, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v3}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-direct {v2, v3}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    const/4 v3, 0x0

    .line 281
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/TimelineItem;->getVideos()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 282
    iget-object v3, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mVideoAdapters:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    new-instance v3, Landroid/support/v17/leanback/widget/HeaderItem;

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/TimelineItem;->getGroupTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 284
    new-instance v1, Landroid/support/v17/leanback/widget/ListRow;

    invoke-direct {v1, v3, v2}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 285
    iget-object v2, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v2, v1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public getLayoutResourceId()I
    .locals 1

    const v0, 0x7f0c0034

    return v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 95
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 96
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->refresh(Z)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 83
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onCreate(Landroid/os/Bundle;)V

    .line 84
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "library"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/Library;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 85
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 86
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 87
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 88
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 89
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 90
    new-instance p1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 91
    new-instance p1, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Lcom/synology/dsvideo/ui/TimelineRowsFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 126
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onDestroy()V

    .line 127
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 128
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 130
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mHomeVideosTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_1

    .line 131
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 133
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 115
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onPause()V

    .line 116
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 105
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onResume()V

    .line 106
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundURI:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 107
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 109
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->notifyDataChanged()V

    .line 110
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "action_update_view"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 121
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onStop()V

    return-void
.end method

.method public refresh(Z)V
    .locals 1

    .line 152
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->showLoadingView()V

    if-eqz p1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/CacheManager;->removeTimelineItemCache(Ljava/lang/String;)V

    .line 156
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/CacheManager;->getTimelineItemCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 157
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/CacheManager;->getTimelineItemCache(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTimelineItems:Ljava/util/List;

    .line 158
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->onDataLoaded()V

    goto :goto_0

    .line 160
    :cond_1
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideoTimeline()V

    .line 161
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideos()V

    :goto_0
    return-void
.end method

.method public setTitleListener(Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    return-void
.end method

.method public showTitle(Z)V
    .locals 1

    .line 137
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->showTitle(Z)V

    .line 138
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    if-eqz v0, :cond_0

    .line 139
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;->onShowTitle(Z)V

    :cond_0
    return-void
.end method
