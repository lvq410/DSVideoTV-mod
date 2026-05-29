.class public Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/FilterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FilterContentFragment"
.end annotation


# static fields
.field private static final FILTER_TYPE:Ljava/lang/String; = "filter_type"

.field private static final TITLE:Ljava/lang/String; = "title"


# instance fields
.field private mConditions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;"
        }
    .end annotation
.end field

.field private mContentTask:Lcom/synology/sylib/net/NetworkTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Lcom/synology/dsvideo/model/vo/MetadataV2Vo;",
            ">;"
        }
    .end annotation
.end field

.field private mFilterData:Lcom/synology/dsvideo/model/FilterData;

.field private mFilterType:Ljava/lang/String;

.field private mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

.field private mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

.field private mTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 211
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    return-object p1
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->updateSelectAllStatus()V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Ljava/lang/String;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->unSelectedAll()V

    return-void
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 211
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->selectedAll()V

    return-void
.end method

.method static synthetic access$600(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Ljava/lang/String;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;Ljava/util/List;)V
    .locals 0

    .line 211
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    return-void
.end method

.method private createAction(ILjava/lang/String;Z)Landroid/support/v17/leanback/widget/GuidedAction;
    .locals 3

    .line 421
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v1, p1

    .line 422
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 423
    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 p2, -0x1

    .line 424
    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checkSetId(I)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 425
    invoke-virtual {p1, p3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checked(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 426
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object p1

    return-object p1
.end method

.method private loadDataFromDS()V
    .locals 3

    .line 353
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 354
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    .line 356
    :cond_0
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$2;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    .line 363
    new-instance v1, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$3;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V

    .line 375
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    new-instance v1, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$4;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    invoke-virtual {v0, v1}, Lcom/synology/sylib/net/NetworkTask;->setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V

    .line 387
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/synology/sylib/net/NetworkTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public static newInstance(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;
    .locals 2

    .line 224
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "title"

    .line 225
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "filter_type"

    .line 226
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    new-instance p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;-><init>()V

    .line 228
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private refresh()V
    .locals 10

    .line 307
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showLoadingView()V

    .line 308
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 309
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_0

    :goto_0
    const/4 v1, -0x1

    goto :goto_1

    :sswitch_0
    const-string v2, "watchedstatus"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v2, "rating"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_1

    :sswitch_2
    const-string v2, "filecount"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_1

    :sswitch_3
    const-string v2, "resolution"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_1

    :sswitch_4
    const-string v2, "duration"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_1
    const v2, 0x7f100021

    const-string v5, "{0}"

    packed-switch v1, :pswitch_data_0

    .line 346
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->loadDataFromDS()V

    goto/16 :goto_2

    .line 317
    :pswitch_0
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f1001a1

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "watched"

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f1001a2

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "watching"

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f1001a0

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "unwatched"

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 320
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    goto/16 :goto_2

    .line 337
    :pswitch_1
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100133

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v5, 0xe

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100134

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v4, 0xf

    const/16 v5, 0x22

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100135

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v4, 0x23

    const/16 v5, 0x36

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 340
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100136

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v4, 0x37

    const/16 v5, 0x4a

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100137

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v4, 0x4b

    const/16 v5, 0x5e

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 342
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f100138

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/RatingFromTo;

    const/16 v4, 0x5f

    const/16 v5, 0x64

    invoke-direct {v3, v4, v5}, Lcom/synology/dsvideo/model/vo/RatingFromTo;-><init>(II)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    goto/16 :goto_2

    .line 323
    :pswitch_2
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f10009f

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "single"

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 324
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v2, 0x7f10009e

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "multiple"

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    goto/16 :goto_2

    .line 311
    :pswitch_3
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v3, 0x7f100120

    invoke-virtual {p0, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;

    const/16 v7, 0x400

    const/16 v8, 0x240

    invoke-direct {v6, v4, v7, v4, v8}, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;-><init>(IIII)V

    invoke-direct {v1, v3, v6}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    new-instance v3, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;

    const/16 v6, 0x500

    const/16 v9, 0x2d0

    invoke-direct {v3, v7, v6, v8, v9}, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;-><init>(IIII)V

    const-string v7, "720p"

    invoke-direct {v1, v7, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 313
    new-instance v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1080p"

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;

    invoke-direct {v3, v6, v4, v9, v4}, Lcom/synology/dsvideo/model/vo/ResolutionFromTo;-><init>(IIII)V

    invoke-direct {v1, v2, v3}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    goto/16 :goto_2

    :pswitch_4
    const v1, 0x7f1000f5

    .line 328
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 329
    new-instance v6, Lcom/synology/dsvideo/model/FilterData$Condition;

    const v7, 0x7f100022

    invoke-virtual {p0, v7}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "10"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/synology/dsvideo/model/vo/DurationFromTo;

    const/16 v9, 0xa

    invoke-direct {v8, v3, v9}, Lcom/synology/dsvideo/model/vo/DurationFromTo;-><init>(II)V

    invoke-direct {v6, v7, v8}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    new-instance v3, Lcom/synology/dsvideo/model/FilterData$Condition;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "10 ~ 30"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/synology/dsvideo/model/vo/DurationFromTo;

    const/16 v8, 0x1e

    invoke-direct {v7, v9, v8}, Lcom/synology/dsvideo/model/vo/DurationFromTo;-><init>(II)V

    invoke-direct {v3, v6, v7}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    new-instance v3, Lcom/synology/dsvideo/model/FilterData$Condition;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "30 ~ 60"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/synology/dsvideo/model/vo/DurationFromTo;

    const/16 v9, 0x3c

    invoke-direct {v7, v8, v9}, Lcom/synology/dsvideo/model/vo/DurationFromTo;-><init>(II)V

    invoke-direct {v3, v6, v7}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    new-instance v3, Lcom/synology/dsvideo/model/FilterData$Condition;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "60 ~ 120"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/synology/dsvideo/model/vo/DurationFromTo;

    const/16 v8, 0x78

    invoke-direct {v7, v9, v8}, Lcom/synology/dsvideo/model/vo/DurationFromTo;-><init>(II)V

    invoke-direct {v3, v6, v7}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    new-instance v3, Lcom/synology/dsvideo/model/FilterData$Condition;

    invoke-virtual {p0, v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "120"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/synology/dsvideo/model/vo/DurationFromTo;

    invoke-direct {v2, v8, v4}, Lcom/synology/dsvideo/model/vo/DurationFromTo;-><init>(II)V

    invoke-direct {v3, v1, v2}, Lcom/synology/dsvideo/model/FilterData$Condition;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;)V

    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x76bbb26c -> :sswitch_4
        -0x5f5e8754 -> :sswitch_3
        -0x4e3e96ed -> :sswitch_2
        -0x37ea4e63 -> :sswitch_1
        0x65a02f20 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private selectedAll()V
    .locals 3

    .line 452
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 455
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v0

    .line 456
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 457
    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/synology/dsvideo/model/FilterData;->addAllConditionInCategory(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 458
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;Z)V

    return-void
.end method

.method private setUpActions(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;)V"
        }
    .end annotation

    .line 403
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    .line 404
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->updateSelectAllStatus()V

    .line 406
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 407
    :goto_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 408
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 409
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    iget-object v4, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    .line 410
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lcom/synology/dsvideo/model/FilterData;->isConditionExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 409
    invoke-direct {p0, v0, v2, v1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->createAction(ILjava/lang/String;Z)Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 412
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 413
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showEmptyView()V

    goto :goto_1

    .line 415
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->showMainView()V

    .line 417
    :goto_1
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setActions(Ljava/util/List;)V

    return-void
.end method

.method private setUpActions(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/FilterData$Condition;",
            ">;Z)V"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    .line 392
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->updateSelectAllStatus()V

    .line 394
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 395
    :goto_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 396
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 397
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->createAction(ILjava/lang/String;Z)Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 399
    :cond_0
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setActions(Ljava/util/List;)V

    return-void
.end method

.method private unSelectedAll()V
    .locals 2

    .line 462
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 465
    :cond_0
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v0

    .line 466
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/FilterData;->clearAllConditionInCategory(Ljava/lang/String;)Ljava/util/List;

    .line 467
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->setUpActions(Ljava/util/List;Z)V

    return-void
.end method

.method private updateSelectAllStatus()V
    .locals 2

    .line 441
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_0

    .line 444
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/model/FilterData;->getFilterByCategory(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 445
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;->setChecked(Z)V

    goto :goto_0

    .line 447
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mSelectedAllImage:Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;->setChecked(Z)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 240
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 241
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->refresh()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 233
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    .line 234
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "filter_type"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    .line 235
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mTitle:Ljava/lang/String;

    .line 236
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
    .locals 1

    .line 250
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mGuidedActionsStylist:Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;

    return-object v0
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    .line 299
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mTitle:Ljava/lang/String;

    .line 302
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f08008c

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 303
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onDestroy()V
    .locals 1

    .line 476
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onDestroy()V

    .line 477
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mContentTask:Lcom/synology/sylib/net/NetworkTask;

    if-eqz v0, :cond_0

    .line 478
    invoke-virtual {v0}, Lcom/synology/sylib/net/NetworkTask;->abort()V

    :cond_0
    return-void
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 431
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mConditions:Ljava/util/List;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/FilterData$Condition;

    .line 432
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/FilterData$Condition;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/model/FilterData;->isConditionExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 433
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/model/FilterData;->removeCondition(Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData$Condition;)V

    goto :goto_0

    .line 435
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterData:Lcom/synology/dsvideo/model/FilterData;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->mFilterType:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/model/FilterData;->addCondition(Ljava/lang/String;Lcom/synology/dsvideo/model/FilterData$Condition;)V

    .line 437
    :goto_0
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->updateSelectAllStatus()V

    return-void
.end method

.method public onProvideTheme()I
    .locals 1

    const v0, 0x7f11015a

    return v0
.end method

.method public onResume()V
    .locals 1

    .line 471
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 472
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getGuidedActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    return-void
.end method
