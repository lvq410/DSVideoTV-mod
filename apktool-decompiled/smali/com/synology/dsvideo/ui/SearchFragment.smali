.class public Lcom/synology/dsvideo/ui/SearchFragment;
.super Landroid/support/v17/leanback/app/SearchSupportFragment;
.source "SearchFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/SearchSupportFragment$SearchResultProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/SearchFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final FINISH_ON_RECOGNIZER_CANCELED:Z = true

.field private static final REQUEST_SPEECH:I = 0x10

.field private static final TAG:Ljava/lang/String; = "SearchFragment"


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mBackgroundURI:Ljava/lang/String;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private final mHandler:Landroid/os/Handler;

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mQuery:Ljava/lang/String;

.field private mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

.field mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;-><init>()V

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    return-void
.end method

.method private LoadMoreIfNecessary()V
    .locals 3

    .line 276
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->needLoadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f1000e0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 280
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/SearchFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchFragment$3;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadMore(Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/SearchFragment;Ljava/util/Collection;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->onContentLoaded(Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/SearchFragment;Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/SearchFragment;->openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/SearchFragment;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/ui/SearchFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/SearchFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/SearchFragment;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->LoadMoreIfNecessary()V

    return-void
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/SearchFragment;Ljava/util/Collection;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->onLoadMoreContentLoaded(Ljava/util/Collection;)V

    return-void
.end method

.method private loadData()V
    .locals 3

    .line 198
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 199
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 200
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/SearchFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/SearchFragment$2;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method private loadQuery(Ljava/lang/String;)V
    .locals 2

    .line 186
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "nil"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 187
    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mQuery:Ljava/lang/String;

    .line 188
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mQuery:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/model/FilterData;->setKeyword(Ljava/lang/String;)V

    .line 190
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 191
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {p1}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 193
    :cond_0
    new-instance p1, Lcom/synology/dsvideo/loader/VideoSearchLoader;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    sget-object v1, Lcom/synology/dsvideo/Common$VideoCategory;->ALL:Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-direct {p1, v0, v1}, Lcom/synology/dsvideo/loader/VideoSearchLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/Common$VideoCategory;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    .line 194
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->loadData()V

    :cond_1
    return-void
.end method

.method private onContentLoaded(Ljava/util/Collection;)V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 221
    new-instance p1, Landroid/support/v17/leanback/widget/HeaderItem;

    const v0, 0x7f100125

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/SearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    .line 222
    new-instance v0, Landroid/support/v17/leanback/widget/ListRow;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {v0, p1, v1}, Landroid/support/v17/leanback/widget/ListRow;-><init>(Landroid/support/v17/leanback/widget/HeaderItem;Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 223
    iget-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->add(Ljava/lang/Object;)V

    return-void
.end method

.method private onLoadMoreContentLoaded(Ljava/util/Collection;)V
    .locals 2

    .line 226
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    return-void
.end method

.method private openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 3

    const-string v0, "tvshow"

    .line 243
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "library"

    .line 245
    iget-object v2, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    goto :goto_0

    .line 247
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string v1, "video_id"

    .line 249
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "video_type"

    .line 250
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "poster_url"

    .line 251
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 253
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v1, "hero"

    .line 252
    invoke-static {p2, p1, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 255
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 256
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public getResultsAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    .locals 1

    .line 164
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object v0
.end method

.method public hasResults()Z
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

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

    .line 150
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->hasResults()Z

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    .line 142
    invoke-virtual {p0, p3, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->setSearchQuery(Landroid/content/Intent;Z)V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 84
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onCreate(Landroid/os/Bundle;)V

    .line 85
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 86
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Landroid/support/v17/leanback/widget/ListRowPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mRowsAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 87
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 88
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "library_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/SearchFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "video_type"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    new-instance v1, Lcom/synology/dsvideo/model/vo/Library;

    const-string v2, "Search"

    invoke-direct {v1, p1, v0, v2}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 91
    new-instance p1, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    new-instance v0, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v0}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/Presenter;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mvideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 92
    invoke-virtual {p0, p0}, Lcom/synology/dsvideo/ui/SearchFragment;->setSearchResultProvider(Landroid/support/v17/leanback/app/SearchSupportFragment$SearchResultProvider;)V

    .line 93
    new-instance p1, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewClickedListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;Lcom/synology/dsvideo/ui/SearchFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 94
    new-instance p1, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;

    invoke-direct {p1, p0, v0}, Lcom/synology/dsvideo/ui/SearchFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;Lcom/synology/dsvideo/ui/SearchFragment$1;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    .line 95
    new-instance p1, Lcom/synology/dsvideo/ui/SearchFragment$1;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/ui/SearchFragment$1;-><init>(Lcom/synology/dsvideo/ui/SearchFragment;)V

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->setSpeechRecognitionCallback(Landroid/support/v17/leanback/widget/SpeechRecognitionCallback;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 129
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onDestroy()V

    .line 130
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 110
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onPause()V

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 0

    .line 170
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->loadQuery(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    .line 177
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/SearchFragment;->loadQuery(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onResume()V
    .locals 3

    .line 115
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onResume()V

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundURI:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 117
    iget-object v1, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/synology/dsvideo/ui/SearchFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->release()V

    .line 124
    invoke-super {p0}, Landroid/support/v17/leanback/app/SearchSupportFragment;->onStop()V

    return-void
.end method
