.class public Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;
.super Landroid/support/v17/leanback/widget/GuidedActionsStylist;
.source "CustomGuidedActionsStylist.java"


# instance fields
.field private mEmptyView:Landroid/view/View;

.field private mLoadingView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 19
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a00ee

    .line 20
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mLoadingView:Landroid/view/View;

    const p2, 0x7f0a0082

    .line 21
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mEmptyView:Landroid/view/View;

    return-object p1
.end method

.method public onProvideLayoutId()I
    .locals 1

    const v0, 0x7f0c0038

    return v0
.end method

.method public showEmptyView()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mLoadingView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 36
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 39
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showLoadingView()V
    .locals 2

    .line 26
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mLoadingView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 27
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 29
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    .line 30
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showMainView()V
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mLoadingView:Landroid/view/View;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 48
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method
