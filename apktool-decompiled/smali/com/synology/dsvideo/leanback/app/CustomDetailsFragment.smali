.class public Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;
.source "CustomDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;
    }
.end annotation


# static fields
.field private static DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "DetailsFragment"


# instance fields
.field private mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

.field private mContainerListAlignTop:I

.field private mExternalOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

.field private mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

.field private final mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

.field private mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

.field private final mSetSelectionRunnable:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 74
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;-><init>()V

    .line 98
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;-><init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mSetSelectionRunnable:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;

    .line 100
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;)Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mExternalOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-object p0
.end method

.method private onRowSelected(II)V
    .locals 11

    .line 310
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 311
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ObjectAdapter;->size()I

    move-result v2

    if-eqz v2, :cond_1

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    goto :goto_0

    .line 315
    :cond_0
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->showTitle(Z)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 313
    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->showTitle(Z)V

    :goto_1
    if-eqz v0, :cond_2

    .line 317
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ObjectAdapter;->size()I

    move-result v0

    if-le v0, p1, :cond_2

    .line 318
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    .line 319
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v2

    :goto_2
    if-ge v1, v2, :cond_2

    .line 322
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildViewHolder(Landroid/view/View;)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    .line 323
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Landroid/support/v17/leanback/widget/RowPresenter;

    .line 325
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/support/v17/leanback/widget/RowPresenter;->getRowViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;

    move-result-object v7

    .line 326
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getAdapterPosition()I

    move-result v8

    move-object v5, p0

    move v9, p1

    move v10, p2

    .line 324
    invoke-virtual/range {v5 .. v10}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onSetRowStatus(Landroid/support/v17/leanback/widget/RowPresenter;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method private setupChildFragmentLayout()V
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setVerticalGridViewLayout(Landroid/support/v17/leanback/widget/VerticalGridView;)V

    return-void
.end method

.method private setupFocusSearchListener()V
    .locals 3

    .line 283
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getTitleHelper()Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 285
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a0071

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/BrowseFrameLayout;

    .line 287
    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->getOnFocusSearchListener()Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/BrowseFrameLayout;->setOnFocusSearchListener(Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    return-object v0
.end method

.method public getOnItemViewClickedListener()Landroid/support/v17/leanback/widget/OnItemViewClickedListener;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    return-object v0
.end method

.method public getRowsFragment()Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    return-object v0
.end method

.method getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method protected inflateTitle(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0028

    const/4 v0, 0x0

    .line 210
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 165
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->onCreate(Landroid/os/Bundle;)V

    .line 168
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0700de

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mContainerListAlignTop:I

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const v0, 0x7f0c0049

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const v0, 0x7f0a0071

    .line 175
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 176
    invoke-virtual {p0, p1, v0, p3}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->inflateTitle(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 178
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 180
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p3

    const v0, 0x7f0a007a

    invoke-virtual {p3, v0}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object p3

    check-cast p3, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    if-nez p3, :cond_1

    .line 183
    new-instance p3, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    invoke-direct {p3}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;-><init>()V

    iput-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    .line 184
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p3

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    .line 185
    invoke-virtual {p3, v0, v1}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 187
    :cond_1
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    invoke-virtual {p3, v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    .line 188
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    invoke-virtual {p3, v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V

    .line 189
    iget-object p3, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    invoke-virtual {p3, v0}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    if-eqz p1, :cond_3

    const p3, 0x7f0a0042

    .line 192
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 193
    instance-of p3, p1, Landroid/support/v17/leanback/widget/TitleView;

    if-eqz p3, :cond_2

    .line 194
    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setTitleView(Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 196
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setTitleView(Lcom/synology/dsvideo/leanback/widget/CustomTitleView;)V

    :cond_3
    :goto_0
    return-object p2
.end method

.method protected onSetDetailsOverviewRowStatus(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;III)V
    .locals 2

    const/4 v0, 0x0

    if-le p4, p3, :cond_0

    .line 376
    invoke-virtual {p1, p2, v0}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->setState(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p4, p3, :cond_1

    if-ne p5, v1, :cond_1

    .line 378
    invoke-virtual {p1, p2, v0}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->setState(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;I)V

    goto :goto_0

    :cond_1
    if-ne p4, p3, :cond_2

    if-nez p5, :cond_2

    .line 380
    invoke-virtual {p1, p2, v1}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->setState(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;I)V

    goto :goto_0

    :cond_2
    const/4 p3, 0x2

    .line 382
    invoke-virtual {p1, p2, p3}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->setState(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;I)V

    :goto_0
    return-void
.end method

.method protected onSetRowStatus(Landroid/support/v17/leanback/widget/RowPresenter;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;III)V
    .locals 7

    .line 349
    instance-of v0, p1, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    if-eqz v0, :cond_0

    .line 350
    move-object v2, p1

    check-cast v2, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    move-object v3, p2

    check-cast v3, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;

    move-object v1, p0

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onSetDetailsOverviewRowStatus(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter$ViewHolder;III)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 0

    .line 389
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->onStart()V

    .line 390
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setupChildFragmentLayout()V

    .line 391
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setupFocusSearchListener()V

    return-void
.end method

.method public setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V
    .locals 3

    .line 116
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    .line 117
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ObjectAdapter;->getPresenterSelector()Landroid/support/v17/leanback/widget/PresenterSelector;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PresenterSelector;->getPresenters()[Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 119
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 120
    aget-object v2, v0, v1

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setupPresenter(Landroid/support/v17/leanback/widget/Presenter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "DetailsFragment"

    const-string v1, "PresenterSelector.getPresenters() not implemented"

    .line 123
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    if-eqz v0, :cond_2

    .line 126
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    :cond_2
    return-void
.end method

.method public setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    if-eq v0, p1, :cond_0

    .line 149
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mOnItemViewClickedListener:Landroid/support/v17/leanback/widget/OnItemViewClickedListener;

    .line 150
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mRowsFragment:Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setOnItemViewClickedListener(Landroid/support/v17/leanback/widget/OnItemViewClickedListener;)V

    :cond_0
    return-void
.end method

.method public setOnItemViewSelectedListener(Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mExternalOnItemViewSelectedListener:Landroid/support/v17/leanback/widget/OnItemViewSelectedListener;

    return-void
.end method

.method public setSelectedPosition(I)V
    .locals 1

    const/4 v0, 0x1

    .line 295
    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setSelectedPosition(IZ)V

    return-void
.end method

.method public setSelectedPosition(IZ)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mSetSelectionRunnable:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;

    iput p1, v0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->mPosition:I

    .line 303
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mSetSelectionRunnable:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;

    iput-boolean p2, p1, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;->mSmooth:Z

    .line 304
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 305
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mSetSelectionRunnable:Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment$SetSelectionRunnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method setVerticalGridViewLayout(Landroid/support/v17/leanback/widget/VerticalGridView;)V
    .locals 2

    .line 215
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->mContainerListAlignTop:I

    neg-int v0, v0

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffset(I)V

    const/high16 v0, -0x40800000    # -1.0f

    .line 216
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffsetPercent(F)V

    const/4 v1, 0x0

    .line 217
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffset(I)V

    .line 218
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffsetPercent(F)V

    .line 219
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignment(I)V

    return-void
.end method

.method protected setupDetailsOverviewRowPresenter(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;)V
    .locals 6

    .line 241
    new-instance v0, Landroid/support/v17/leanback/widget/ItemAlignmentFacet;

    invoke-direct {v0}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet;-><init>()V

    .line 243
    new-instance v1, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;

    invoke-direct {v1}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;-><init>()V

    const v2, 0x7f0a0072

    .line 244
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentViewId(I)V

    .line 245
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0700e0

    .line 246
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    neg-int v3, v3

    .line 245
    invoke-virtual {v1, v3}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentOffset(I)V

    const/4 v3, 0x0

    .line 247
    invoke-virtual {v1, v3}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentOffsetPercent(F)V

    .line 249
    new-instance v4, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;

    invoke-direct {v4}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;-><init>()V

    .line 250
    invoke-virtual {v4, v2}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentViewId(I)V

    const v2, 0x7f0a0076

    .line 251
    invoke-virtual {v4, v2}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentFocusViewId(I)V

    .line 252
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f0700e1

    .line 253
    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    neg-int v2, v2

    .line 252
    invoke-virtual {v4, v2}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentOffset(I)V

    .line 254
    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;->setItemAlignmentOffsetPercent(F)V

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v4, v2, v1

    .line 257
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/ItemAlignmentFacet;->setAlignmentDefs([Landroid/support/v17/leanback/widget/ItemAlignmentFacet$ItemAlignmentDef;)V

    .line 258
    const-class v1, Landroid/support/v17/leanback/widget/ItemAlignmentFacet;

    invoke-virtual {p1, v1, v0}, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;->setFacet(Ljava/lang/Class;Ljava/lang/Object;)V

    return-void
.end method

.method protected setupPresenter(Landroid/support/v17/leanback/widget/Presenter;)V
    .locals 1

    .line 230
    instance-of v0, p1, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    if-eqz v0, :cond_0

    .line 231
    check-cast p1, Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setupDetailsOverviewRowPresenter(Landroid/support/v17/leanback/widget/FullWidthDetailsOverviewRowPresenter;)V

    :cond_0
    return-void
.end method
