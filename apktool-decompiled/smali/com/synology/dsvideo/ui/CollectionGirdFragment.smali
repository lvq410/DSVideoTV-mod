.class public Lcom/synology/dsvideo/ui/CollectionGirdFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.source "CollectionGirdFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapterProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final NUM_COLUMNS:I = 0x4


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field mOrbRefresh:Landroid/support/v17/leanback/widget/SearchOrbView;

.field private mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

.field private mSelectedCollectionPosition:I

.field private mStartLoadTime:J

.field mTitleText:Landroid/widget/TextView;

.field mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

.field private mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

.field private mloader:Lcom/synology/dsvideo/loader/ItemListLoader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;-><init>()V

    .line 55
    new-instance v0, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    invoke-direct {v0, p0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    return-void
.end method

.method private LoadMoreIfNecessary()V
    .locals 3

    .line 297
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->needLoadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f1000e0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 301
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionGirdFragment$6;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$6;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadMore(Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Z)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->refresh(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Ljava/util/Collection;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->onContentLoaded(Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method

.method static synthetic access$502(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/model/vo/Collection;)Lcom/synology/dsvideo/model/vo/Collection;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    return-object p1
.end method

.method static synthetic access$602(Lcom/synology/dsvideo/ui/CollectionGirdFragment;I)I
    .locals 0

    .line 47
    iput p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollectionPosition:I

    return p1
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->LoadMoreIfNecessary()V

    return-void
.end method

.method private loadCollectionVideos()V
    .locals 3

    .line 183
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 184
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$5;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method private loadCollections()V
    .locals 3

    .line 161
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 162
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 165
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mStartLoadTime:J

    .line 166
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionGirdFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$4;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method private onContentLoaded(Ljava/util/Collection;)V
    .locals 2

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 209
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 210
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 211
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->showMainView()V

    goto :goto_0

    .line 213
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->showEmptyView()V

    :goto_0
    return-void
.end method

.method private openDetailActivity(Landroid/view/View;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 3

    .line 263
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "video_id"

    .line 264
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "video_type"

    .line 265
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "poster_url"

    .line 266
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    iget-object p2, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object p2

    const-string v1, "collection_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 269
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string v1, "hero"

    .line 268
    invoke-static {p2, p1, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 271
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 272
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private refresh(Z)V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 149
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    invoke-virtual {p1}, Lcom/synology/dsvideo/CacheManager;->clearCollectionListCache()V

    :cond_0
    const p1, 0x7f100110

    .line 151
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setTitle(Ljava/lang/CharSequence;)V

    .line 152
    new-instance p1, Lcom/synology/dsvideo/loader/CollectionLoader;

    invoke-direct {p1, v1}, Lcom/synology/dsvideo/loader/CollectionLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    .line 153
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->loadCollections()V

    goto :goto_0

    .line 155
    :cond_1
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Collection;->getDisplayTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setTitle(Ljava/lang/CharSequence;)V

    .line 156
    new-instance p1, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    invoke-direct {p1, v1, v0}, Lcom/synology/dsvideo/loader/CollectionVideoListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/model/vo/Collection;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    .line 157
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->loadCollectionVideos()V

    :goto_0
    return-void
.end method

.method private setupFragment()V
    .locals 2

    .line 218
    new-instance v0, Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;-><init>()V

    const/4 v1, 0x4

    .line 219
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setNumberOfColumns(I)V

    .line 220
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setGridPresenter(Landroid/support/v17/leanback/widget/VerticalGridPresenter;)V

    const v0, 0x7f060022

    .line 222
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setSearchAffordanceColor(I)V

    .line 224
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 225
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method

.method private setupToolBar()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$2;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setOnFocusSearchListener(Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;)V

    .line 115
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mOrbRefresh:Landroid/support/v17/leanback/widget/SearchOrbView;

    new-instance v1, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/SearchOrbView$Colors;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOrbColors(Landroid/support/v17/leanback/widget/SearchOrbView$Colors;)V

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mOrbRefresh:Landroid/support/v17/leanback/widget/SearchOrbView;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionGirdFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$3;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/SearchOrbView;->setOnOrbClickedListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mainFragmentAdapter:Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    return-object v0
.end method

.method protected isLastRow(I)Z
    .locals 2

    .line 293
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x4

    .line 294
    div-int/lit8 p1, p1, 0x4

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 125
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 126
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->refresh(Z)V

    return-void
.end method

.method public onCollectionPop()Z
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollection:Lcom/synology/dsvideo/model/vo/Collection;

    .line 233
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->refresh(Z)V

    .line 234
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mSelectedCollectionPosition:I

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 235
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    const/4 v0, 0x1

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 66
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onCreate(Landroid/os/Bundle;)V

    .line 67
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 68
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 69
    new-instance p1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {p1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    .line 70
    const-class v0, Lcom/synology/dsvideo/model/VideoItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 71
    const-class v0, Lcom/synology/dsvideo/model/vo/Collection;

    new-instance v1, Lcom/synology/dsvideo/presenter/CollectionCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/CollectionCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 72
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 73
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 74
    iget-object p1, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 75
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->getMainFragmentAdapter()Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;

    move-result-object p1

    # [MOD] null 检查
    if-eqz p1, :cond_mod_skip_title
    invoke-virtual {p1}, Landroid/support/v17/leanback/app/BrowseSupportFragment$MainFragmentAdapter;->getFragmentHost()Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;

    move-result-object p1

    if-eqz p1, :cond_mod_skip_title
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/support/v17/leanback/app/BrowseSupportFragment$FragmentHost;->showTitleView(Z)V
    :cond_mod_skip_title

    .line 77
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setupFragment()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c002a

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 85
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 87
    iget-object p2, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    new-instance p3, Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;

    invoke-direct {p3, p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment$1;-><init>(Lcom/synology/dsvideo/ui/CollectionGirdFragment;)V

    invoke-virtual {p2, p3}, Landroid/support/v17/leanback/widget/BrowseFrameLayout;->setOnFocusSearchListener(Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;)V

    .line 99
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->setupToolBar()V

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 140
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onDestroy()V

    .line 141
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 0

    .line 130
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 135
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onStop()V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mTitleText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showTitle(Z)V
    .locals 4

    .line 325
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setVisibility(I)V

    .line 326
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionGirdFragment;->mTitleText:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
