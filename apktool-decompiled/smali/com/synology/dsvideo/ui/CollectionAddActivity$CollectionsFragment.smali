.class public Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "CollectionAddActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/CollectionAddActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CollectionsFragment"
.end annotation


# instance fields
.field private mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

.field private mCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Collection;",
            ">;"
        }
    .end annotation
.end field

.field private mGetCollectionsTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/CollectionListVo;",
            ">;"
        }
    .end annotation
.end field

.field private mInitCollections:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mVideoId:Ljava/lang/String;

.field private mVideoType:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Lcom/synology/dsvideo/net/WebApiConnectionManager;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    return-object p0
.end method

.method static synthetic access$102(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCollections:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->createActions()V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mVideoId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mVideoType:Ljava/lang/String;

    return-object p0
.end method

.method private addVideo(Lcom/synology/dsvideo/model/vo/Collection;)V
    .locals 2

    .line 158
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$5;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$5;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;Lcom/synology/dsvideo/model/vo/Collection;)V

    .line 164
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p1, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private createActions()V
    .locals 8

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 103
    :goto_0
    iget-object v3, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCollections:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 104
    iget-object v3, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCollections:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/vo/Collection;

    .line 106
    iget-object v4, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mInitCollections:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 107
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/Collection;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 112
    :goto_1
    new-instance v5, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v6, v2

    .line 113
    invoke-virtual {v5, v6, v7}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v5

    check-cast v5, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 114
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/Collection;->getDisplayTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v5, -0x1

    .line 115
    invoke-virtual {v3, v5}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 116
    invoke-virtual {v3, v4}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checked(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v3

    check-cast v3, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 117
    invoke-virtual {v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v3

    .line 112
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 119
    :cond_2
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->setActions(Ljava/util/List;)V

    return-void
.end method

.method private deleteVideo(Lcom/synology/dsvideo/model/vo/Collection;)V
    .locals 2

    .line 168
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$6;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;Lcom/synology/dsvideo/model/vo/Collection;)V

    .line 174
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p1, v1}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getCollectionList()V
    .locals 3

    .line 123
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mGetCollectionsTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 126
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$2;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mGetCollectionsTask:Lcom/synology/sylib/net/NetworkTask;

    .line 131
    new-instance v1, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$3;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 142
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mGetCollectionsTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$4;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 154
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mGetCollectionsTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private setResult()V
    .locals 3

    .line 96
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "refresh"

    const/4 v2, 0x1

    .line 97
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 98
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 77
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 78
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getCollectionList()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 49
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCM:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    .line 50
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "video_id"

    .line 51
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mVideoId:Ljava/lang/String;

    const-string v1, "video_type"

    .line 52
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mVideoType:Ljava/lang/String;

    const-string v1, "collection_ids"

    .line 53
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mInitCollections:Ljava/util/ArrayList;

    .line 54
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
    .locals 1

    .line 58
    new-instance v0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment$1;-><init>(Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;)V

    return-object v0
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f100110

    .line 68
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008f

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 72
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 83
    iget-object v0, p0, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->mCollections:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/Collection;

    .line 87
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 88
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->addVideo(Lcom/synology/dsvideo/model/vo/Collection;)V

    goto :goto_0

    .line 90
    :cond_1
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->deleteVideo(Lcom/synology/dsvideo/model/vo/Collection;)V

    .line 92
    :goto_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/CollectionAddActivity$CollectionsFragment;->setResult()V

    return-void
.end method
