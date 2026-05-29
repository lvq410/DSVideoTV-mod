.class public Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;
.super Landroid/support/v17/leanback/widget/GuidanceStylist;
.source "PlayFileSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileInfoStylist"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;
    }
.end annotation


# instance fields
.field mAudioCodecView:Landroid/widget/TextView;

.field mBitrateView:Landroid/widget/TextView;

.field mContainerView:Landroid/widget/TextView;

.field mDurationView:Landroid/widget/TextView;

.field mFileNameView:Landroid/widget/TextView;

.field mResolutionView:Landroid/widget/TextView;

.field mSizeView:Landroid/widget/TextView;

.field mVideoCodecView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 280
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/GuidanceStylist;-><init>()V

    return-void
.end method

.method private addAnimator(Ljava/util/List;Landroid/view/View;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;",
            "Landroid/view/View;",
            "I)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 408
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 409
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 410
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p3, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 411
    iget p3, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-static {v0, p3}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object p3

    .line 412
    invoke-virtual {p3, p2}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 413
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;)Landroid/view/View;
    .locals 1

    .line 349
    invoke-super {p0, p1, p2, p3}, Landroid/support/v17/leanback/widget/GuidanceStylist;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;)Landroid/view/View;

    move-result-object p1

    .line 350
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 351
    check-cast p3, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;

    .line 352
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getContainer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 354
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getDuration()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getResolution()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 356
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getSize()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getBitrate()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getVideoCodec()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;->getAudioCodec()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 368
    invoke-super {p0}, Landroid/support/v17/leanback/widget/GuidanceStylist;->onDestroyView()V

    const/4 v0, 0x0

    .line 369
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    .line 370
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    .line 371
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    .line 372
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    .line 373
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    .line 374
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    .line 375
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    .line 376
    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    return-void
.end method

.method public onImeAppearing(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;)V"
        }
    .end annotation

    .line 382
    invoke-super {p0, p1}, Landroid/support/v17/leanback/widget/GuidanceStylist;->onImeAppearing(Ljava/util/List;)V

    .line 383
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    const v1, 0x7f0400eb

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 384
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 385
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 386
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 387
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 388
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 389
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 390
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    return-void
.end method

.method public onImeDisappearing(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;)V"
        }
    .end annotation

    .line 395
    invoke-super {p0, p1}, Landroid/support/v17/leanback/widget/GuidanceStylist;->onImeDisappearing(Ljava/util/List;)V

    .line 396
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    const v1, 0x7f0400ec

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 397
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 398
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 399
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 400
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 401
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 402
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    .line 403
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->addAnimator(Ljava/util/List;Landroid/view/View;I)V

    return-void
.end method

.method public onProvideLayoutId()I
    .locals 1

    const v0, 0x7f0c00af

    return v0
.end method
