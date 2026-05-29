.class public Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/HistoryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HistoryListFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method private createActions(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;)V"
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "com.synology.dsvideo"

    invoke-static {v0, v1}, Lcom/synology/sylib/history/ShareHistoryManager;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 82
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 83
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/HistoryRecord;

    .line 84
    new-instance v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v4, v1

    .line 85
    invoke-virtual {v3, v4, v5}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 86
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 87
    invoke-virtual {v2}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "********"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 88
    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v2

    .line 84
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 63
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->createActions(Ljava/util/List;)V

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f1000e7

    .line 54
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 57
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008d

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 58
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 68
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 69
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    invoke-static {p1}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;->newInstance(I)Lcom/synology/dsvideo/ui/HistoryActivity$HistoryOptionFragment;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 73
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 75
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->createActions(Ljava/util/List;)V

    .line 76
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/HistoryActivity$HistoryListFragment;->setActions(Ljava/util/List;)V

    return-void
.end method
