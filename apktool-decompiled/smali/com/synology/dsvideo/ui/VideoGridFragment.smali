.class public Lcom/synology/dsvideo/ui/VideoGridFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.source "VideoGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;,
        Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;,
        Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;
    }
.end annotation


# instance fields
.field private mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

.field mBrowseFrame:Landroid/support/v17/leanback/widget/BrowseFrameLayout;

.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCacheManager:Lcom/synology/dsvideo/CacheManager;

.field private mChannelTitle:Ljava/lang/String;

.field private mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

.field private mDefaultColumns:I

.field private mFolderStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;",
            ">;"
        }
    .end annotation
.end field

.field private mLibrary:Lcom/synology/dsvideo/model/vo/Library;

.field private mProgramTitle:Ljava/lang/String;

.field private mTag:I

.field private mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

.field private mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

.field mloader:Lcom/synology/dsvideo/loader/ItemListLoader;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;-><init>()V

    .line 80
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mFolderStack:Ljava/util/Stack;

    .line 81
    new-instance v0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    return-void
.end method

.method private LoadMoreIfNecessary()V
    .locals 3

    .line 350
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->needLoadMore()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f1000e0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 354
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/VideoGridFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoGridFragment$2;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->loadMore(Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/VideoGridFragment;Ljava/util/Collection;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->onContentLoaded(Ljava/util/Collection;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/ui/VideoGridFragment;)V
    .locals 0

    .line 71
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->LoadMoreIfNecessary()V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/VideoGridFragment;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/VideoGridFragment;->openDetailActivity(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/VideoGridFragment;)Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    return-object p0
.end method

.method static synthetic access$402(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;)Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    return-object p1
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/VideoGridFragment;)Ljava/util/Stack;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mFolderStack:Ljava/util/Stack;

    return-object p0
.end method

.method static synthetic access$602(Lcom/synology/dsvideo/ui/VideoGridFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mProgramTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$702(Lcom/synology/dsvideo/ui/VideoGridFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mChannelTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/ui/VideoGridFragment;)Lcom/synology/dsvideo/BackgroundHelper;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    return-object p0
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/ui/VideoGridFragment;)Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    return-object p0
.end method

.method private loadData(Z)V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->clear()V

    .line 196
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    new-instance v1, Lcom/synology/dsvideo/ui/VideoGridFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/VideoGridFragment$1;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/loader/ItemListLoader;->refresh(ZLcom/synology/dsvideo/loader/OnItemListLoadListener;)V

    return-void
.end method

.method public static newInstance(Lcom/synology/dsvideo/model/vo/Library;I)Lcom/synology/dsvideo/ui/VideoGridFragment;
    .locals 3

    .line 90
    new-instance v0, Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;-><init>()V

    .line 91
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "library"

    .line 92
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p0, "tag"

    .line 93
    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 94
    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private onContentLoaded(Ljava/util/Collection;)V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->addAll(ILjava/util/Collection;)V

    .line 222
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 223
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->showMainView()V

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->showEmptyView()V

    :goto_0
    return-void
.end method

.method private onFolderStackPop()Z
    .locals 3

    .line 246
    iget v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTag:I

    const v1, 0x7f100029

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mFolderStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 252
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mFolderStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    .line 253
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    .line 254
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    invoke-virtual {v1}, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->getPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 255
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    const/4 v0, 0x1

    return v0
.end method

.method private onGroupPop()Z
    .locals 5

    .line 260
    iget v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTag:I

    const v1, 0x7f100099

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-ne v0, v1, :cond_0

    .line 261
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mProgramTitle:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 262
    iput-object v3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mProgramTitle:Ljava/lang/String;

    .line 263
    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    .line 264
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    return v2

    :cond_0
    const v1, 0x7f100093

    if-ne v0, v1, :cond_1

    .line 268
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mChannelTitle:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 269
    iput-object v3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mChannelTitle:Ljava/lang/String;

    .line 270
    invoke-virtual {p0, v4}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    .line 271
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    return v2

    :cond_1
    return v4
.end method

.method private openDetailActivity(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "tvshow"

    .line 315
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "library"

    .line 317
    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    goto :goto_0

    .line 319
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/synology/dsvideo/ui/VideoDetailsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    const-string v1, "video_id"

    .line 321
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "video_type"

    .line 322
    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "poster_url"

    .line 323
    invoke-virtual {v0, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 325
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string p3, "hero"

    .line 324
    invoke-static {p2, p1, p3}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object p1

    .line 327
    invoke-virtual {p1}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 328
    invoke-virtual {p0, v0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private setupFragment()V
    .locals 2

    .line 230
    iget v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mDefaultColumns:I

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setGridPresenter(I)V

    .line 231
    new-instance v0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    .line 232
    new-instance v0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewSelectedListener;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$1;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    return-void
.end method


# virtual methods
.method protected isLastRow(I)Z
    .locals 2

    .line 346
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v0

    iget v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mDefaultColumns:I

    div-int/2addr v0, v1

    .line 347
    div-int/2addr p1, v1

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

    .line 140
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 141
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    return-void
.end method

.method public onBackPressed()Z
    .locals 1

    .line 242
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->onFolderStackPop()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->onGroupPop()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 104
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onCreate(Landroid/os/Bundle;)V

    .line 105
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "library"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/vo/Library;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 106
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "tag"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTag:I

    .line 107
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 108
    invoke-static {}, Lcom/synology/dsvideo/CacheManager;->getInstance()Lcom/synology/dsvideo/CacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCacheManager:Lcom/synology/dsvideo/CacheManager;

    .line 109
    new-instance p1, Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p1, p0}, Lcom/synology/dsvideo/BackgroundHelper;-><init>(Landroid/support/v4/app/Fragment;)V

    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mBackgroundHelper:Lcom/synology/dsvideo/BackgroundHelper;

    .line 110
    new-instance p1, Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    invoke-direct {p1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;-><init>()V

    .line 111
    const-class v0, Lcom/synology/dsvideo/model/VideoItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/VideoCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/VideoCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 112
    const-class v0, Lcom/synology/dsvideo/model/FolderItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/FolderCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 113
    const-class v0, Lcom/synology/dsvideo/model/GroupItem;

    new-instance v1, Lcom/synology/dsvideo/presenter/GroupCardPresenter;

    invoke-direct {v1}, Lcom/synology/dsvideo/presenter/GroupCardPresenter;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/support/v17/leanback/widget/ClassPresenterSelector;->addClassPresenter(Ljava/lang/Class;Landroid/support/v17/leanback/widget/Presenter;)Landroid/support/v17/leanback/widget/ClassPresenterSelector;

    .line 114
    new-instance v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    invoke-direct {v0, p1}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;-><init>(Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mVideoAdapter:Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    .line 115
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 117
    iget p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTag:I

    const v0, 0x7f100029

    const/4 v1, 0x4

    if-ne p1, v0, :cond_0

    .line 118
    iput v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mDefaultColumns:I

    goto :goto_1

    .line 120
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "movie"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    .line 121
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getType()Ljava/lang/String;

    move-result-object p1

    const-string v0, "tvshow"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 124
    :cond_1
    iput v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mDefaultColumns:I

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x6

    .line 122
    iput p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mDefaultColumns:I

    .line 127
    :goto_1
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setupFragment()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0035

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 135
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 146
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onDestroy()V

    .line 147
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 148
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    invoke-virtual {v0}, Lcom/synology/dsvideo/loader/ItemListLoader;->abort()V

    :cond_0
    return-void
.end method

.method public refresh(Z)V
    .locals 4

    .line 160
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->showLoadingView()V

    .line 161
    iget v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTag:I

    const v1, 0x7f100029

    if-ne v0, v1, :cond_0

    .line 163
    new-instance v0, Lcom/synology/dsvideo/loader/FolderListLoader;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mCurrentFolderStackItem:Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    invoke-virtual {v2}, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->getFolderId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/loader/FolderListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    goto/16 :goto_2

    :cond_0
    const v1, 0x7f100099

    if-ne v0, v1, :cond_2

    .line 166
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mProgramTitle:Ljava/lang/String;

    const-string v1, "group_program"

    if-nez v0, :cond_1

    .line 167
    new-instance v0, Lcom/synology/dsvideo/loader/GroupListLoader;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {v0, v2, v1}, Lcom/synology/dsvideo/loader/GroupListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    goto :goto_2

    .line 169
    :cond_1
    new-instance v0, Lcom/synology/dsvideo/loader/GroupVideoListLoader;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    iget-object v3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mProgramTitle:Ljava/lang/String;

    invoke-direct {v0, v2, v3, v1}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    goto :goto_2

    :cond_2
    const v1, 0x7f100093

    if-ne v0, v1, :cond_4

    .line 173
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mChannelTitle:Ljava/lang/String;

    const-string v1, "group_channel"

    if-nez v0, :cond_3

    .line 174
    new-instance v0, Lcom/synology/dsvideo/loader/GroupListLoader;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {v0, v2, v1}, Lcom/synology/dsvideo/loader/GroupListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    goto :goto_2

    .line 176
    :cond_3
    new-instance v0, Lcom/synology/dsvideo/loader/GroupVideoListLoader;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    iget-object v3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mChannelTitle:Ljava/lang/String;

    invoke-direct {v0, v2, v3, v1}, Lcom/synology/dsvideo/loader/GroupVideoListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    goto :goto_2

    :cond_4
    const v1, 0x7f100020

    if-ne v0, v1, :cond_5

    .line 181
    sget-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->ALL:Lcom/synology/dsvideo/Common$VideoCategory;

    goto :goto_1

    :cond_5
    const v1, 0x7f100114

    if-ne v0, v1, :cond_6

    .line 183
    sget-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_ADDED:Lcom/synology/dsvideo/Common$VideoCategory;

    goto :goto_1

    :cond_6
    const v1, 0x7f100117

    if-ne v0, v1, :cond_7

    .line 185
    sget-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_WATCHED:Lcom/synology/dsvideo/Common$VideoCategory;

    goto :goto_1

    :cond_7
    const v1, 0x7f100116

    if-eq v0, v1, :cond_9

    const v1, 0x7f100115

    if-ne v0, v1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v0, 0x0

    goto :goto_1

    .line 187
    :cond_9
    :goto_0
    sget-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_RELEASE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 189
    :goto_1
    new-instance v1, Lcom/synology/dsvideo/loader/VideoListLoader;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mLibrary:Lcom/synology/dsvideo/model/vo/Library;

    invoke-direct {v1, v2, v0}, Lcom/synology/dsvideo/loader/VideoListLoader;-><init>(Lcom/synology/dsvideo/model/vo/Library;Lcom/synology/dsvideo/Common$VideoCategory;)V

    iput-object v1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mloader:Lcom/synology/dsvideo/loader/ItemListLoader;

    .line 191
    :goto_2
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->loadData(Z)V

    return-void
.end method

.method public setGridPresenter(I)V
    .locals 1

    .line 236
    new-instance v0, Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;-><init>()V

    .line 237
    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setNumberOfColumns(I)V

    .line 238
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/VideoGridFragment;->setGridPresenter(Landroid/support/v17/leanback/widget/VerticalGridPresenter;)V

    return-void
.end method

.method public setTitleListener(Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    return-void
.end method

.method public showTitle(Z)V
    .locals 1

    .line 153
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->showTitle(Z)V

    .line 154
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment;->mTitleListener:Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;

    if-eqz v0, :cond_0

    .line 155
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment$TitleListener;->onShowTitle(Z)V

    :cond_0
    return-void
.end method
