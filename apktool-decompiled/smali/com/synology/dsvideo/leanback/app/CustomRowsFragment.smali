.class public Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;
.source "CustomRowsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$RowViewHolderExtra;,
        Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "RowsFragment"


# instance fields
.field private mAfterEntranceTransition:Z

.field private mAlignedTop:I

.field private final mBridgeAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

.field private mEmptyView:Landroid/view/View;

.field private mExpand:Z

.field private mExternalAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

.field private mLoadingView:Landroid/view/View;

.field private mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

.field private mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

.field private mPresenterMapper:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/support/v17/leanback/widget/Presenter;",
            ">;"
        }
    .end annotation
.end field

.field private mRecycledViewPool:Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

.field private mRowScaleEnabled:Z

.field private mRowScaleFactor:F

.field private mScaleFrameLayout:Landroid/support/v17/leanback/widget/ScaleFrameLayout;

.field mSelectAnimatorDuration:I

.field mSelectAnimatorInterpolator:Landroid/view/animation/Interpolator;

.field private mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

.field private mSubPosition:I

.field private mViewsCreated:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;-><init>()V

    const/4 v0, 0x1

    .line 118
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExpand:Z

    .line 124
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAfterEntranceTransition:Z

    .line 133
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectAnimatorInterpolator:Landroid/view/animation/Interpolator;

    .line 378
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mBridgeAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExternalAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setupSharedViewPool(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    return-void
.end method

.method static synthetic access$202(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mViewsCreated:Z

    return p1
.end method

.method static synthetic access$300(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V
    .locals 0

    .line 52
    invoke-static {p0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setRowViewSelected(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    return-void
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExpand:Z

    return p0
.end method

.method static synthetic access$500(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;Z)V
    .locals 0

    .line 52
    invoke-static {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setRowViewExpanded(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;Z)V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/OnItemViewClickedListener;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAfterEntranceTransition:Z

    return p0
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    return-object p0
.end method

.method static synthetic access$902(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    return-object p1
.end method

.method private freezeRows(Z)V
    .locals 5

    .line 594
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 596
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 599
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 600
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v4

    check-cast v4, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 601
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object v3

    .line 602
    invoke-virtual {v4, v3, p1}, Landroid/support/v17/leanback/widget/RowPresenter;->freeze(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static getRowViewHolder(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 664
    :cond_0
    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 665
    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object p0

    return-object p0
.end method

.method private needsScale()Z
    .locals 1

    .line 556
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRowScaleEnabled:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExpand:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static setRowViewExpanded(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;Z)V
    .locals 1

    .line 368
    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/RowPresenter;

    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Landroid/support/v17/leanback/widget/RowPresenter;->setRowViewExpanded(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Z)V

    return-void
.end method

.method private static setRowViewSelected(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V
    .locals 1

    .line 373
    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getExtraObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$RowViewHolderExtra;

    .line 374
    invoke-virtual {v0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$RowViewHolderExtra;->animateSelect(ZZ)V

    .line 375
    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/RowPresenter;

    invoke-virtual {p0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p0

    invoke-virtual {p2, p0, p1}, Landroid/support/v17/leanback/widget/RowPresenter;->setRowViewSelected(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Z)V

    return-void
.end method

.method private setupSharedViewPool(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 2

    .line 453
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 454
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object p1

    .line 456
    instance-of v0, p1, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;

    if-eqz v0, :cond_2

    .line 457
    check-cast p1, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/HorizontalGridView;

    move-result-object v0

    .line 459
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRecycledViewPool:Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    if-nez v1, :cond_0

    .line 460
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/HorizontalGridView;->getRecycledViewPool()Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRecycledViewPool:Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    goto :goto_0

    .line 462
    :cond_0
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/HorizontalGridView;->setRecycledViewPool(Landroid/support/v7/widget/RecyclerView$RecycledViewPool;)V

    .line 466
    :goto_0
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;->getBridgeAdapter()Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    move-result-object p1

    .line 467
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mPresenterMapper:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 468
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;->getPresenterMapper()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mPresenterMapper:Ljava/util/ArrayList;

    goto :goto_1

    .line 470
    :cond_1
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;->setPresenterMapper(Ljava/util/ArrayList;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private updateWindowAlignOffset()V
    .locals 2

    .line 567
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAlignedTop:I

    .line 568
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->needsScale()Z

    move-result v1

    if-eqz v1, :cond_0

    int-to-float v0, v0

    .line 569
    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRowScaleFactor:F

    div-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 571
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffset(I)V

    return-void
.end method


# virtual methods
.method public enableRowScaling(Z)V
    .locals 0

    .line 217
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRowScaleEnabled:Z

    return-void
.end method

.method protected findGridViewFromRoot(Landroid/view/View;)Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 1

    const v0, 0x7f0a0056

    .line 145
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/VerticalGridView;

    return-object p1
.end method

.method public getFirstFocusableView()Landroid/view/View;
    .locals 1

    .line 539
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    return-object v0
.end method

.method public getLayoutResourceId()I
    .locals 1

    const v0, 0x7f0c0070

    return v0
.end method

.method public getOnItemViewClickedListener()Landroid/support/v17/leanback/widget/OnItemViewClickedListener;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    return-object v0
.end method

.method public getOnItemViewSelectedListener()Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-object v0
.end method

.method public getRowViewHolder(I)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;
    .locals 1

    .line 250
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 255
    :cond_0
    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->findViewHolderForAdapterPosition(I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 254
    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getRowViewHolder(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method getScaleView()Landroid/view/View;
    .locals 1

    .line 354
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getSelectedPosition()I
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->getSelectedPosition()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 265
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onCreate(Landroid/os/Bundle;)V

    .line 266
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b0009

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectAnimatorDuration:I

    .line 268
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090002

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRowScaleFactor:F

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 275
    invoke-super {p0, p1, p2, p3}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a013e

    .line 276
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v17/leanback/widget/ScaleFrameLayout;

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mScaleFrameLayout:Landroid/support/v17/leanback/widget/ScaleFrameLayout;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    const/4 v0, 0x0

    .line 298
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mViewsCreated:Z

    .line 299
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onDestroyView()V

    return-void
.end method

.method public onExpandTransitionStart(ZLjava/lang/Runnable;)V
    .locals 0

    .line 544
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onTransitionPrepare()Z

    .line 545
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->onTransitionStart()V

    if-eqz p1, :cond_0

    .line 547
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void

    .line 552
    :cond_0
    new-instance p1, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;

    invoke-direct {p1, p0, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;-><init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$ExpandPreLayout;->execute()V

    return-void
.end method

.method onRowSelected(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;II)V
    .locals 1

    .line 223
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    if-ne p1, p2, :cond_0

    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSubPosition:I

    if-eq v0, p4, :cond_4

    .line 226
    :cond_0
    iput p4, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSubPosition:I

    const/4 p4, 0x0

    if-eqz p1, :cond_1

    .line 228
    invoke-static {p1, p4, p4}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setRowViewSelected(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    .line 230
    :cond_1
    check-cast p2, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    const/4 p1, 0x1

    if-eqz p2, :cond_2

    .line 232
    invoke-static {p2, p1, p4}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setRowViewSelected(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;ZZ)V

    :cond_2
    if-nez p3, :cond_3

    .line 235
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->showTitle(Z)V

    goto :goto_0

    .line 237
    :cond_3
    invoke-virtual {p0, p4}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->showTitle(Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onTransitionEnd()V
    .locals 1

    .line 589
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onTransitionEnd()V

    const/4 v0, 0x0

    .line 590
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->freezeRows(Z)V

    return-void
.end method

.method public onTransitionPrepare()Z
    .locals 2

    .line 489
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onTransitionPrepare()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 491
    invoke-direct {p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->freezeRows(Z)V

    :cond_0
    return v0
.end method

.method public bridge synthetic onTransitionStart()V
    .locals 0

    .line 52
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onTransitionStart()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 283
    invoke-super {p0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a0042

    .line 286
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setTitleView(Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V

    .line 287
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    const v0, 0x7f0a013b

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentViewId(I)V

    .line 288
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSaveChildrenPolicy(I)V

    const p2, 0x7f0a0082

    .line 289
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mEmptyView:Landroid/view/View;

    const p2, 0x7f0a00ee

    .line 290
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mLoadingView:Landroid/view/View;

    const/4 p1, 0x0

    .line 292
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRecycledViewPool:Landroid/support/v7/widget/RecyclerView$RecycledViewPool;

    .line 293
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mPresenterMapper:Ljava/util/ArrayList;

    return-void
.end method

.method public setEntranceTransitionState(Z)V
    .locals 5

    .line 613
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAfterEntranceTransition:Z

    .line 614
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 616
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 619
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 620
    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 621
    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object v2

    .line 622
    iget-boolean v4, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAfterEntranceTransition:Z

    invoke-virtual {v3, v2, v4}, Landroid/support/v17/leanback/widget/RowPresenter;->setEntranceTransitionState(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setExpand(Z)V
    .locals 4

    .line 173
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExpand:Z

    .line 174
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->updateRowScaling()V

    .line 177
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 180
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 181
    invoke-virtual {p1, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 182
    iget-boolean v3, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExpand:Z

    invoke-static {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setRowViewExpanded(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method setExternalAdapterListener(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mExternalAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    return-void
.end method

.method setItemAlignment()V
    .locals 2

    .line 304
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->setItemAlignment()V

    .line 305
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 306
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffsetWithPadding(Z)V

    :cond_0
    return-void
.end method

.method public setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V
    .locals 1

    .line 155
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    .line 156
    iget-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mViewsCreated:Z

    if-nez p1, :cond_0

    return-void

    .line 157
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Item clicked listener must be set before views are created"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V
    .locals 4

    .line 191
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    .line 192
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 194
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 196
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 198
    invoke-virtual {p1, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 199
    invoke-static {v2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getRowViewHolder(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/BaseOnItemViewSelectedListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method setScalePivots(FF)V
    .locals 1

    .line 363
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mScaleFrameLayout:Landroid/support/v17/leanback/widget/ScaleFrameLayout;

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/ScaleFrameLayout;->setPivotX(F)V

    .line 364
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mScaleFrameLayout:Landroid/support/v17/leanback/widget/ScaleFrameLayout;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/ScaleFrameLayout;->setPivotY(F)V

    return-void
.end method

.method public bridge synthetic setSelectedPosition(I)V
    .locals 0

    .line 52
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->setSelectedPosition(I)V

    return-void
.end method

.method public bridge synthetic setSelectedPosition(IZ)V
    .locals 0

    .line 52
    invoke-super {p0, p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->setSelectedPosition(IZ)V

    return-void
.end method

.method public setSelectedPosition(IZLandroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V
    .locals 2

    .line 640
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p3, :cond_1

    .line 646
    new-instance v1, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;

    invoke-direct {v1, p0, p3}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment$2;-><init>(Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;Landroid/support/v17/leanback/widget/Presenter$ViewHolderTask;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz p2, :cond_2

    .line 654
    invoke-virtual {v0, p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPositionSmooth(ILandroid/support/v17/leanback/widget/ViewHolderTask;)V

    goto :goto_1

    .line 656
    :cond_2
    invoke-virtual {v0, p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(ILandroid/support/v17/leanback/widget/ViewHolderTask;)V

    :goto_1
    return-void
.end method

.method setWindowAlignmentFromTop(I)V
    .locals 1

    .line 576
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mAlignedTop:I

    .line 577
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 579
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->updateWindowAlignOffset()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 581
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffsetPercent(F)V

    const/4 v0, 0x0

    .line 583
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignment(I)V

    :cond_0
    return-void
.end method

.method public showEmptyView()V
    .locals 3

    .line 323
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mLoadingView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 324
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 327
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 329
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 330
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public showLoadingView()V
    .locals 2

    .line 311
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mLoadingView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 312
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 314
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mEmptyView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    .line 315
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 317
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 318
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public showMainView()V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mLoadingView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 336
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 339
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 341
    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 342
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method updateAdapter()V
    .locals 2

    .line 477
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->updateAdapter()V

    const/4 v0, 0x0

    .line 478
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mSelectedViewHolder:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    const/4 v0, 0x0

    .line 479
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mViewsCreated:Z

    .line 481
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getBridgeAdapter()Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 483
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mBridgeAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;->setAdapterListener(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;)V

    :cond_0
    return-void
.end method

.method protected updateRowScaling()V
    .locals 2

    .line 560
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->needsScale()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->mRowScaleFactor:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 561
    :goto_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getScaleView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 562
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getScaleView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 563
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->updateWindowAlignOffset()V

    return-void
.end method
