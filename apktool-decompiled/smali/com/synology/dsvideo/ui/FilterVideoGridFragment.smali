.class public Lcom/synology/dsvideo/ui/FilterVideoGridFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.source "FilterVideoGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewSelectedListener;
    }
.end annotation


# static fields
.field private static final NUM_COLUMNS:I = 0x5


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field private mBackgroundURI:Ljava/lang/String;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mStartLoadTime:J

.field mTitleText:Landroid/widget/TextView;

.field mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

.field private mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field private mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

# [MOD] 随机推荐模式标志
.field private mRandomMode:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    return-void
.end method

.method private LoadMoreIfNecessary()V
    .locals 3

    # [MOD] 随机模式不加载更多
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mRandomMode:Z
    if-nez v0, :cond_1

    .line 224
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->needLoadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f1000e0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 228
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$2;-><init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadMore(Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Ljava/util/Collection;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->onContentLoaded(Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->openDetailActivity(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mBackgroundURI:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->LoadMoreIfNecessary()V

    return-void
.end method

.method private loadData()V
    .locals 3

    .line 130
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->showLoadingView()V

    .line 131
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 132
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 135
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mStartLoadTime:J

    .line 136
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$1;-><init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method private onContentLoaded(Ljava/util/Collection;)V
    .locals 3

    # [MOD] 随机模式：shuffle 并截取前 20 条
    iget-boolean v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mRandomMode:Z
    if-eqz v0, :cond_no_shuffle

    # Collection → ArrayList 用于 shuffle
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-static {v0}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    # 截取前 20 条
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v1
    const/16 v2, 0x14
    if-le v1, v2, :cond_no_trim
    invoke-interface {v0, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v1
    invoke-interface {v1}, Ljava/util/List;->clear()V

    :cond_no_trim
    move-object p1, v0

    :cond_no_shuffle
    .line 153
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 154
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 155
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->showMainView()V

    goto :goto_0

    .line 157
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->showEmptyView()V

    :goto_0
    return-void
.end method

.method private openDetailActivity(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "tvshow"

    .line 183
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "library"

    .line 185
    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    goto :goto_0

    .line 187
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string v1, "video_id"

    .line 189
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "video_type"

    .line 190
    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "poster_url"

    .line 191
    invoke-virtual {v0, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 193
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string p3, "hero"

    .line 192
    invoke-static {p2, p1, p3}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 195
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 196
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private setupFragment()V
    .locals 2

    .line 161
    new-instance v0, Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;-><init>()V

    const/4 v1, 0x5

    .line 162
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setNumberOfColumns(I)V

    .line 163
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setGridPresenter(Landroid/support/v17/leanback/widget/VerticalGridPresenter;)V

    .line 165
    new-instance v0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Lcom/synology/dsvideo/ui/FilterVideoGridFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 166
    new-instance v0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewSelectedListener;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/FilterVideoGridFragment;Lcom/synology/dsvideo/ui/FilterVideoGridFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method


# virtual methods
.method protected isLastRow(I)Z
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v0

    div-int/lit8 v0, v0, 0x5

    .line 221
    div-int/lit8 p1, p1, 0x5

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
    .locals 3

    .line 110
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    # [MOD] 检查 random_mode 标志
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v2
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string p1, "random_mode"
    const/4 v0, 0x0
    invoke-virtual {v2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result p1
    iput-boolean p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mRandomMode:Z

    .line 111
    new-instance p1, Lcom/synology/dsvideo/loader/VideoFilterLoader;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    sget-object v1, Lcom/synology/dsvideo/Common$VideoCategory;->ALL:Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-direct {p1, v0, v1}, Lcom/synology/dsvideo/loader/VideoFilterLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/Common$VideoCategory;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    # [MOD] random_mode 时设置标题并居中
    iget-boolean p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mRandomMode:Z
    if-eqz p1, :cond_mod_no_title
    const-string p1, "\u968f\u673a\u63a8\u8350"
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setTitle(Ljava/lang/CharSequence;)V
    # 将 tv_title 的 LayoutParams 改为 centerHorizontal
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mTitleText:Landroid/widget/TextView;
    if-eqz p1, :cond_mod_no_title
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    # 移除 alignParentEnd (rule 21)，添加 centerHorizontal (rule 14)
    const/16 v1, 0x15
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
    const/16 v1, 0xe
    const/4 v2, -0x1
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V
    # 移除 marginEnd
    const/4 v1, 0x0
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :cond_mod_no_title

    .line 112
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->loadData()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 81
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onCreate(Landroid/os/Bundle;)V

    .line 82
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 83
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 84
    new-instance p1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {p1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    .line 85
    const-class v0, Lcom/synology/dsvideo/model/VideoItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 86
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 87
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 88
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 89
    invoke-virtual {p1}, Lcom/synology/dsvideo/BackgroundHelper;->setBackgroundToDefault()V

    .line 93
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setupFragment()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c002a

    const/4 v0, 0x0

    .line 99
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 101
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 103
    iget-object p2, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mToolBar:Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Lcom/synology/dsvideo/ui/widget/CustomFocusLinearLayout;->setVisibility(I)V

    .line 104
    iget-object p2, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/vo/Library;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->setTitle(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 124
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onDestroy()V

    .line 125
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 117
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onResume()V

    .line 118
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mBackgroundURI:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 119
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterVideoGridFragment;->mTitleText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
