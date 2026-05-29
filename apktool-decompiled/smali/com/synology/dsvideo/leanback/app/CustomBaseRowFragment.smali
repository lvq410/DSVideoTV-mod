.class abstract Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;
.source "CustomBaseRowFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/leanback/BrowseContainer;


# instance fields
.field private mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

.field private mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

.field private mPendingTransitionPrepare:Z

.field private mPresenterSelector:Landroid/support/v17/leanback/widget/PresenterSelector;

.field private final mRowSelectedListener:Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;

.field private mSelectedPosition:I

.field private mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;-><init>()V

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    .line 44
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mRowSelectedListener:Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;

    return-void
.end method

.method static synthetic access$002(Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;I)I
    .locals 0

    .line 34
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    return p1
.end method


# virtual methods
.method findGridViewFromRoot(Landroid/view/View;)Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 0

    .line 71
    check-cast p1, Landroid/support/v17/leanback/widget/VerticalGridView;

    return-object p1
.end method

.method public final getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    return-object v0
.end method

.method final getBridgeAdapter()Landroid/support/v17/leanback/widget/ItemBridgeAdapter;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    return-object v0
.end method

.method getItem(Landroid/support/v17/leanback/widget/Row;I)Ljava/lang/Object;
    .locals 1

    .line 184
    instance-of v0, p1, Landroid/support/v17/leanback/widget/ListRow;

    if-eqz v0, :cond_0

    .line 185
    check-cast p1, Landroid/support/v17/leanback/widget/ListRow;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ListRow;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/ObjectAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract getLayoutResourceId()I
.end method

.method public final getPresenterSelector()Landroid/support/v17/leanback/widget/PresenterSelector;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/PresenterSelector;

    return-object v0
.end method

.method public getSelectedPosition()I
    .locals 1

    .line 140
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    return v0
.end method

.method public getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->getLayoutResourceId()I

    move-result p3

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 62
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->findGridViewFromRoot(Landroid/view/View;)Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    .line 63
    iget-boolean p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPendingTransitionPrepare:Z

    if-eqz p2, :cond_0

    .line 64
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPendingTransitionPrepare:Z

    .line 65
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->onTransitionPrepare()Z

    :cond_0
    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 87
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomBrandedFragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    return-void
.end method

.method onRowSelected(Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$ViewHolder;II)V
    .locals 0

    return-void
.end method

.method public onTransitionEnd()V
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 214
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setLayoutFrozen(Z)V

    .line 215
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAnimateChildLayout(Z)V

    .line 216
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setPruneChild(Z)V

    .line 217
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusSearchDisabled(Z)V

    .line 218
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setScrollEnabled(Z)V

    :cond_0
    return-void
.end method

.method public onTransitionPrepare()Z
    .locals 3

    .line 193
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 194
    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAnimateChildLayout(Z)V

    .line 195
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setScrollEnabled(Z)V

    return v1

    .line 198
    :cond_0
    iput-boolean v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPendingTransitionPrepare:Z

    return v2
.end method

.method public onTransitionStart()V
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 204
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setPruneChild(Z)V

    .line 205
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setLayoutFrozen(Z)V

    .line 206
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusSearchDisabled(Z)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 76
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    if-eqz p1, :cond_0

    .line 77
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 78
    iget p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 79
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 82
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mRowSelectedListener:Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/VerticalGridView;->setOnChildViewHolderSelectedListener(Landroid/support/v17/leanback/widget/OnChildViewHolderSelectedListener;)V

    return-void
.end method

.method public final setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    .line 111
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->updateAdapter()V

    return-void
.end method

.method setItemAlignment()V
    .locals 2

    .line 223
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 225
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffset(I)V

    .line 226
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffsetPercent(F)V

    :cond_0
    return-void
.end method

.method public final setPresenterSelector(Landroid/support/v17/leanback/widget/PresenterSelector;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/PresenterSelector;

    .line 96
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->updateAdapter()V

    return-void
.end method

.method public setSelectedPosition(I)V
    .locals 1

    const/4 v0, 0x1

    .line 132
    invoke-virtual {p0, p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->setSelectedPosition(IZ)V

    return-void
.end method

.method public setSelectedPosition(IZ)V
    .locals 1

    .line 147
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    if-ne v0, p1, :cond_0

    return-void

    .line 150
    :cond_0
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    .line 151
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    .line 153
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPositionSmooth(I)V

    goto :goto_0

    .line 155
    :cond_1
    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method setWindowAlignmentFromTop(I)V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_0

    .line 234
    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffset(I)V

    .line 235
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffsetPercent(F)V

    .line 237
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignment(I)V

    :cond_0
    return-void
.end method

.method updateAdapter()V
    .locals 3

    .line 165
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    if-eqz v0, :cond_0

    .line 167
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;->clear()V

    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    if-eqz v0, :cond_1

    .line 173
    new-instance v0, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mAdapter:Landroid/support/v17/leanback/widget/ObjectAdapter;

    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mPresenterSelector:Landroid/support/v17/leanback/widget/PresenterSelector;

    invoke-direct {v0, v1, v2}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter;-><init>(Landroid/support/v17/leanback/widget/ObjectAdapter;Landroid/support/v17/leanback/widget/PresenterSelector;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    .line 175
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    if-eqz v0, :cond_2

    .line 176
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 177
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mBridgeAdapter:Landroid/support/v17/leanback/widget/ItemBridgeAdapter;

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mSelectedPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 178
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomBaseRowFragment;->mVerticalGridView:Landroid/support/v17/leanback/widget/VerticalGridView;

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    :cond_2
    return-void
.end method
