.class public Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "CustomGuidedStepFragment.java"


# instance fields
.field private mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
    .locals 1

    .line 13
    new-instance v0, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    return-object v0
.end method

.method public showEmptyView()V
    .locals 1

    .line 25
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showEmptyView()V

    return-void
.end method

.method public showLoadingView()V
    .locals 1

    .line 18
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showLoadingView()V

    return-void
.end method

.method public showMainView()V
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CustomGuidedStepFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showMainView()V

    return-void
.end method
