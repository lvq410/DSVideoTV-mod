.class public Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;
.super Landroid/support/v17/leanback/app/BrandedSupportFragment;
.source "CustomVerticalGridFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/leanback/BrowseContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;
    }
.end annotation


# static fields
.field private static DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "VerticalGridFragment"


# instance fields
.field private mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

.field private final mChildLaidOutListener:Landroid/support/v17/leanback/widget/OnChildLaidOutListener;

.field private mEmptyView:Landroid/view/View;

.field private mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

.field private mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

.field private mLoadingView:Landroid/view/View;

.field private mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

.field private mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

.field private mPendingTransitionPrepare:Z

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field private mSelectedPosition:I

.field private mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

.field private final mViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;-><init>()V

    const/4 v0, -0x1

    .line 59
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    .line 65
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 108
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$2;-><init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    .line 123
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$3;-><init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mChildLaidOutListener:Landroid/support/v17/leanback/widget/OnChildLaidOutListener;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    return-object p0
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 50
    sget-boolean v0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->DEBUG:Z

    return v0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->gridOnItemSelected(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->showOrHideTitle()V

    return-void
.end method

.method private freezeRows(Z)V
    .locals 0

    return-void
.end method

.method private gridOnItemSelected(I)V
    .locals 1

    .line 139
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    if-eq p1, v0, :cond_0

    .line 140
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    .line 141
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->showOrHideTitle()V

    :cond_0
    return-void
.end method

.method private showOrHideTitle()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->findViewHolderForAdapterPosition(I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->hasPreviousViewInSameRow(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 151
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->showTitle(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 153
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->showTitle(Z)V

    :goto_0
    return-void
.end method

.method private updateAdapter()V
    .locals 3

    .line 273
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    if-eqz v0, :cond_0

    .line 274
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    invoke-virtual {v1, v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V

    .line 275
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 276
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mSelectedPosition:I

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    return-object v0
.end method

.method public getFirstFocusableView()Landroid/view/View;
    .locals 1

    .line 292
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    return-object v0
.end method

.method public getGridPresenter()Landroid/support/v17/leanback/widget/VerticalGridPresenter;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    return-object v0
.end method

.method public getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    return-object v0
.end method

.method public notifyDataChanged()V
    .locals 3

    .line 266
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    instance-of v0, v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    if-eqz v0, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;

    const/4 v1, 0x0

    .line 268
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->notifyArrayItemRangeChanged(II)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 204
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0035

    const/4 v0, 0x0

    .line 210
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 262
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onDestroy()V

    return-void
.end method

.method public onDestroyView()V
    .locals 1

    .line 256
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 257
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    return-void
.end method

.method public onExpandTransitionStart(ZLjava/lang/Runnable;)V
    .locals 0

    .line 298
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onTransitionPrepare()Z

    .line 299
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onTransitionStart()V

    if-eqz p1, :cond_0

    .line 301
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 306
    :cond_0
    new-instance p1, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;

    invoke-direct {p1, p0, p2}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;-><init>(Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment$ExpandPreLayout;->execute()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 243
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 244
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 6

    .line 235
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onResume()V

    # [MOD] 检查待更新的播放进度并即时应用
    sget-boolean v0, Lcom/synology/dsvideo/Common;->sPendingWatchUpdate:Z
    if-eqz v0, :cond_mod_skip

    # 获取 adapter
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    move-result-object v0
    instance-of v1, v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    if-eqz v1, :cond_mod_skip

    check-cast v0, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;
    sget-object v1, Lcom/synology/dsvideo/Common;->sUpdatedFileId:Ljava/lang/String;
    if-eqz v1, :cond_mod_clear

    # 遍历 adapter 查找匹配的 VideoItem
    const/4 v2, 0x0
    :goto_mod_loop
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->size()I
    move-result v3
    if-ge v2, v3, :cond_mod_clear

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/ArrayObjectAdapter;->get(I)Ljava/lang/Object;
    move-result-object v3
    instance-of v4, v3, Lcom/synology/dsvideo/model/VideoItem;
    if-eqz v4, :cond_mod_next

    check-cast v3, Lcom/synology/dsvideo/model/VideoItem;
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;
    move-result-object v4
    if-eqz v4, :cond_mod_next

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;
    move-result-object v5
    if-eqz v5, :cond_mod_next
    array-length v4, v5
    if-lez v4, :cond_mod_next

    const/4 v4, 0x0
    aget-object v5, v5, v4
    invoke-virtual {v5}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :cond_mod_next

    # 匹配到了，更新 watchRatio
    sget v4, Lcom/synology/dsvideo/Common;->sUpdatedRatio:F
    invoke-virtual {v3, v4}, Lcom/synology/dsvideo/model/VideoItem;->setWatchRatio(F)V

    :cond_mod_next
    add-int/lit8 v2, v2, 0x1
    goto :goto_mod_loop

    :cond_mod_clear
    # 清除标志
    const/4 v0, 0x0
    sput-boolean v0, Lcom/synology/dsvideo/Common;->sPendingWatchUpdate:Z

    :cond_mod_skip

    .line 236
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->notifyDataChanged()V

    .line 237
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "action_update_view"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 251
    invoke-super {p0}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onStop()V

    return-void
.end method

.method public onTransitionEnd()V
    .locals 3

    .line 340
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 341
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setLayoutFrozen(Z)V

    .line 342
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAnimateChildLayout(Z)V

    .line 343
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setPruneChild(Z)V

    .line 344
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusSearchDisabled(Z)V

    .line 345
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setScrollEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onTransitionPrepare()Z
    .locals 2

    .line 311
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onTransitionPrepareBase()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 313
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->freezeRows(Z)V

    :cond_0
    return v0
.end method

.method onTransitionPrepareBase()Z
    .locals 3

    .line 319
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 320
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAnimateChildLayout(Z)V

    .line 321
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setScrollEnabled(Z)V

    return v1

    .line 324
    :cond_0
    iput-boolean v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mPendingTransitionPrepare:Z

    return v2
.end method

.method public onTransitionStart()V
    .locals 2

    .line 330
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 331
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setPruneChild(Z)V

    .line 332
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setLayoutFrozen(Z)V

    .line 333
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusSearchDisabled(Z)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 217
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/app/BrandedSupportFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a003e

    .line 218
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    const v0, 0x7f0a0082

    .line 219
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mEmptyView:Landroid/view/View;

    const v0, 0x7f0a00ee

    .line 220
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mLoadingView:Landroid/view/View;

    .line 221
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    .line 222
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    .line 223
    iget-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mPendingTransitionPrepare:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 224
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mPendingTransitionPrepare:Z

    .line 225
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->onTransitionPrepareBase()Z

    .line 227
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    iget-object p1, p1, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 228
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mChildLaidOutListener:Landroid/support/v17/leanback/widget/OnChildLaidOutListener;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setOnChildLaidOutListener(Landroid/support/v17/leanback/widget/OnChildLaidOutListener;)V

    .line 230
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->updateAdapter()V

    return-void
.end method

.method public setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    .line 98
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->updateAdapter()V

    return-void
.end method

.method public setEntranceTransitionState(Z)V
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridViewHolder:Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;

    invoke-virtual {v0, v1, p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setEntranceTransitionState(Landroid/support/v17/leanback/widget/VerticalGridPresenter$ViewHolder;Z)V

    return-void
.end method

.method public setGridPresenter(Landroid/support/v17/leanback/widget/VerticalGridPresenter;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 79
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    .line 80
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    .line 81
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    if-eqz p1, :cond_0

    .line 82
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    :cond_0
    return-void

    .line 77
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Grid presenter may not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V
    .locals 1

    .line 197
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    .line 198
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mGridPresenter:Landroid/support/v17/leanback/widget/VerticalGridPresenter;

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridPresenter;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    :cond_0
    return-void
.end method

.method public setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-void
.end method

.method public showEmptyView()V
    .locals 3

    .line 170
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mLoadingView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 174
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 176
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_2

    .line 177
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public showLoadingView()V
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mLoadingView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 159
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mEmptyView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    .line 162
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 164
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_2

    .line 165
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public showMainView()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mLoadingView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 186
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 188
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomVerticalGridFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 189
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method
