.class public Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
.super Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;
.source "CustomPlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;,
        Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;,
        Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;
    }
.end annotation


# static fields
.field private static final ANIMATION_MULTIPLIER:I = 0x1

.field public static final BG_DARK:I = 0x1

.field public static final BG_LIGHT:I = 0x2

.field public static final BG_NONE:I = 0x0

.field private static final DEBUG:Z = false

.field private static final IDLE:I = 0x0

.field private static final IN:I = 0x1

.field private static final OUT:I = 0x2

.field private static START_FADE_OUT:I = 0x1

.field private static final TAG:Ljava/lang/String; = "PlaybackOverlayFragment"


# instance fields
.field private final mAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

.field private mAlignPosition:I

.field private mAnimationTranslateY:I

.field private mBackgroundType:I

.field private mBgAlpha:I

.field private mBgDarkColor:I

.field private mBgFadeInAnimator:Landroid/animation/ValueAnimator;

.field private mBgFadeOutAnimator:Landroid/animation/ValueAnimator;

.field private mBgLightColor:I

.field private mControlRowFadeInAnimator:Landroid/animation/ValueAnimator;

.field private mControlRowFadeOutAnimator:Landroid/animation/ValueAnimator;

.field private mDescriptionFadeInAnimator:Landroid/animation/ValueAnimator;

.field private mDescriptionFadeOutAnimator:Landroid/animation/ValueAnimator;

.field private mFadeCompleteListener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

.field private final mFadeListener:Landroid/animation/Animator$AnimatorListener;

.field private mFadingEnabled:Z

.field private mFadingStatus:I

.field private final mHandler:Landroid/os/Handler;

.field private mInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

.field private mMajorFadeTranslateY:I

.field private mMinorFadeTranslateY:I

.field private final mObserver:Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;

.field private final mOnKeyInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnKeyInterceptListener;

.field private final mOnTouchInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnTouchInterceptListener;

.field private mOtherRowFadeInAnimator:Landroid/animation/ValueAnimator;

.field private mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

.field private mPaddingBottom:I

.field private mResetControlsToPrimaryActionsPending:Z

.field private mRootView:Landroid/view/View;

.field private mShowTimeMs:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;-><init>()V

    const/4 v0, 0x1

    .line 113
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBackgroundType:I

    .line 121
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    const/4 v0, 0x0

    .line 122
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    .line 130
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$1;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeListener:Landroid/animation/Animator$AnimatorListener;

    .line 165
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    .line 174
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$3;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$3;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOnTouchInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnTouchInterceptListener;

    .line 181
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$4;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOnKeyInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnKeyInterceptListener;

    .line 683
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$11;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    .line 734
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$12;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$12;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mObserver:Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Z)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->enableVerticalGridAnimations(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I
    .locals 0

    .line 58
    iget p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    return p0
.end method

.method static synthetic access$1000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setBgAlpha(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Landroid/view/View;
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getControlRowView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I
    .locals 0

    .line 58
    iget p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAnimationTranslateY:I

    return p0
.end method

.method static synthetic access$1300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mResetControlsToPrimaryActionsPending:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->updateControlsBottomSpace(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    return-void
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V
    .locals 0

    .line 58
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->startFadeTimer()V

    return-void
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeCompleteListener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->resetControlsToPrimaryActions(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V

    return-void
.end method

.method static synthetic access$500(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)I
    .locals 0

    .line 58
    iget p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    return p0
.end method

.method static synthetic access$502(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;I)I
    .locals 0

    .line 58
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    return p1
.end method

.method static synthetic access$600()I
    .locals 1

    .line 58
    sget v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    return v0
.end method

.method static synthetic access$700(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    return p0
.end method

.method static synthetic access$800(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Z)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->fade(Z)V

    return-void
.end method

.method static synthetic access$900(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Landroid/view/InputEvent;)Z
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->onInterceptInputEvent(Landroid/view/InputEvent;)Z

    move-result p0

    return p0
.end method

.method private enableVerticalGridAnimations(Z)V
    .locals 1

    .line 196
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setAnimateChildLayout(Z)V

    :cond_0
    return-void
.end method

.method private fade(Z)V
    .locals 6

    .line 514
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 517
    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-eq v1, v0, :cond_2

    :cond_1
    const/4 v1, 0x2

    if-nez p1, :cond_3

    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-ne v2, v1, :cond_3

    :cond_2
    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 521
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    const/16 v3, 0xff

    if-eq v2, v3, :cond_5

    :cond_4
    if-nez p1, :cond_6

    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    if-nez v2, :cond_6

    :cond_5
    return-void

    .line 526
    :cond_6
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getSelectedPosition()I

    move-result v2

    if-nez v2, :cond_7

    .line 527
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mMajorFadeTranslateY:I

    goto :goto_0

    :cond_7
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mMinorFadeTranslateY:I

    :goto_0
    iput v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAnimationTranslateY:I

    .line 529
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-nez v2, :cond_9

    if-eqz p1, :cond_8

    .line 531
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 532
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 533
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 534
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_1

    .line 536
    :cond_8
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 537
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 538
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 539
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_1

    :cond_9
    if-eqz p1, :cond_a

    .line 543
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 544
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 545
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 546
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    goto :goto_1

    .line 548
    :cond_a
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 549
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 550
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    .line 551
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->reverse()V

    :goto_1
    if-eqz p1, :cond_b

    .line 557
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-nez v2, :cond_b

    .line 558
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_b

    .line 560
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/support/v17/leanback/widget/VerticalGridView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget v5, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAnimationTranslateY:I

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setTranslationY(F)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_b
    if-eqz p1, :cond_c

    goto :goto_3

    :cond_c
    const/4 v0, 0x2

    .line 564
    :goto_3
    iput v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    return-void
.end method

.method private getControlRowView()Landroid/view/View;
    .locals 3

    .line 395
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 398
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/support/v17/leanback/widget/VerticalGridView;->findViewHolderForPosition(I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 402
    :cond_1
    iget-object v0, v0, Landroid/support/v7/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    return-object v0
.end method

.method private static loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;
    .locals 4

    .line 372
    invoke-static {p0, p1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object p0

    check-cast p0, Landroid/animation/ValueAnimator;

    .line 373
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    mul-long v0, v0, v2

    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private loadBgAnimator()V
    .locals 3

    .line 378
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$5;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$5;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 385
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f02000d

    invoke-static {v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeInAnimator:Landroid/animation/ValueAnimator;

    .line 386
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 387
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeInAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 389
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f02000e

    invoke-static {v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeOutAnimator:Landroid/animation/ValueAnimator;

    .line 390
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 391
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgFadeOutAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private loadControlRowAnimator()V
    .locals 4

    .line 406
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$6;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$6;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 415
    new-instance v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$7;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 429
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f02000f

    .line 428
    invoke-static {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeInAnimator:Landroid/animation/ValueAnimator;

    .line 430
    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 431
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 434
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f020010

    .line 433
    invoke-static {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    .line 435
    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 436
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mControlRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private loadDescriptionAnimator()V
    .locals 3

    .line 484
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$10;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$10;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 504
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f020011

    .line 503
    invoke-static {v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeInAnimator:Landroid/animation/ValueAnimator;

    .line 505
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 508
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f020012

    .line 507
    invoke-static {v1, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mDescriptionFadeOutAnimator:Landroid/animation/ValueAnimator;

    .line 509
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private loadOtherRowAnimator()V
    .locals 4

    .line 440
    new-instance v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$8;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V

    .line 455
    new-instance v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;

    invoke-direct {v1, p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$9;-><init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$AnimatorListener;)V

    .line 472
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f02000f

    .line 471
    invoke-static {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeInAnimator:Landroid/animation/ValueAnimator;

    .line 473
    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 474
    iget-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeInAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 477
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f020010

    .line 476
    invoke-static {v2, v3}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadAnimator(Landroid/content/Context;I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    .line 478
    invoke-virtual {v2, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 479
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 480
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOtherRowFadeOutAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method private onInterceptInputEvent(Landroid/view/InputEvent;)Z
    .locals 5

    .line 296
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->areControlsHidden()Z

    move-result v0

    .line 301
    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 302
    invoke-interface {v1, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;->handleInputEvent(Landroid/view/InputEvent;)Z

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 304
    :goto_0
    instance-of v3, p1, Landroid/view/KeyEvent;

    if-eqz v3, :cond_1

    .line 305
    check-cast p1, Landroid/view/KeyEvent;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    const/4 v3, 0x4

    const/4 v4, 0x1

    if-eq p1, v3, :cond_4

    const/16 v3, 0x6f

    if-eq p1, v3, :cond_4

    packed-switch p1, :pswitch_data_0

    if-eqz v1, :cond_6

    .line 341
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->tickle()V

    goto :goto_3

    :pswitch_0
    if-eqz v0, :cond_2

    if-nez v1, :cond_3

    .line 321
    :cond_2
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->tickle()V

    :cond_3
    if-eqz v0, :cond_6

    goto :goto_2

    .line 331
    :cond_4
    iget-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    if-eqz p1, :cond_5

    if-nez v0, :cond_5

    .line 333
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    sget v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 334
    invoke-direct {p0, v2}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->fade(Z)V

    :goto_2
    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    if-eqz v1, :cond_6

    .line 336
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->tickle()V

    :cond_6
    :goto_3
    return v1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private resetControlsToPrimaryActions(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 203
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->findViewHolderForPosition(I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 206
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mResetControlsToPrimaryActionsPending:Z

    goto :goto_0

    .line 207
    :cond_1
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v1

    instance-of v1, v1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    if-eqz v1, :cond_2

    .line 208
    iput-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mResetControlsToPrimaryActionsPending:Z

    .line 209
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    .line 210
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;

    .line 209
    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;->showPrimaryActions(Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setBgAlpha(I)V
    .locals 1

    .line 189
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    .line 190
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 191
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method private static setBottomPadding(Landroid/view/View;I)V
    .locals 3

    .line 601
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 602
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 601
    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private startFadeTimer()V
    .locals 4

    .line 365
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 366
    sget v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 367
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mShowTimeMs:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method private updateBackground()V
    .locals 4

    .line 658
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mRootView:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 659
    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgDarkColor:I

    .line 660
    iget v2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBackgroundType:I

    if-eqz v2, :cond_1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 662
    :cond_0
    iget v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgLightColor:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 665
    :goto_0
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method private updateControlsBottomSpace(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;)V
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 671
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 673
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->findViewHolderForPosition(I)Landroid/support/v7/widget/RecyclerView$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;

    :cond_0
    if-eqz p1, :cond_3

    .line 675
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v1

    instance-of v1, v1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    if-eqz v1, :cond_3

    .line 676
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/ObjectAdapter;->size()I

    move-result v1

    .line 677
    :goto_0
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getPresenter()Landroid/support/v17/leanback/widget/Presenter;

    move-result-object v2

    check-cast v2, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;

    .line 678
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ItemBridgeAdapter$ViewHolder;->getViewHolder()Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;

    const/4 v3, 0x1

    if-le v1, v3, :cond_2

    const/4 v0, 0x1

    .line 677
    :cond_2
    invoke-virtual {v2, p1, v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;->showBottomSpace(Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter$ViewHolder;Z)V

    :cond_3
    return-void
.end method


# virtual methods
.method public areControlsHidden()Z
    .locals 1

    .line 292
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getBackgroundType()I
    .locals 1

    .line 654
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBackgroundType:I

    return v0
.end method

.method public getFadeCompleteListener()Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeCompleteListener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    return-object v0
.end method

.method public final getInputEventHandler()Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

    return-object v0
.end method

.method public isFadingEnabled()Z
    .locals 1

    .line 242
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 607
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onCreate(Landroid/os/Bundle;)V

    .line 610
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070121

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAlignPosition:I

    .line 612
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mPaddingBottom:I

    .line 614
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f06006a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgDarkColor:I

    .line 616
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f06006b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgLightColor:I

    .line 618
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0b001d

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mShowTimeMs:I

    .line 620
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070128

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mMajorFadeTranslateY:I

    .line 622
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070130

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mMinorFadeTranslateY:I

    .line 624
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadBgAnimator()V

    .line 625
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadControlRowAnimator()V

    .line 626
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadOtherRowAnimator()V

    .line 627
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->loadDescriptionAnimator()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 721
    invoke-super {p0, p1, p2, p3}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mRootView:Landroid/view/View;

    const/16 p1, 0xff

    .line 722
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBgAlpha:I

    .line 723
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->updateBackground()V

    .line 724
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getRowsFragment()Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAdapterListener:Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/leanback/app/CustomRowsFragment;->setExternalAdapterListener(Landroid/support/v17/leanback/widget/ItemBridgeAdapter$AdapterListener;)V

    .line 725
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mRootView:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    const/4 v0, 0x0

    .line 730
    iput-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mRootView:Landroid/view/View;

    .line 731
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onDestroyView()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 349
    invoke-super {p0}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->onResume()V

    .line 350
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 351
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setBgAlpha(I)V

    .line 352
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->showControlsWhenOnResume()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 353
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->fade(Z)V

    .line 356
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOnTouchInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnTouchInterceptListener;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setOnTouchInterceptListener(Landroid/support/v17/leanback/widget/BaseGridView$OnTouchInterceptListener;)V

    .line 357
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mOnKeyInterceptListener:Landroid/support/v17/leanback/widget/BaseGridView$OnKeyInterceptListener;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setOnKeyInterceptListener(Landroid/support/v17/leanback/widget/BaseGridView$OnKeyInterceptListener;)V

    return-void
.end method

.method public setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V
    .locals 2

    .line 572
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 573
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->getAdapter()Landroid/support/v17/leanback/widget/ObjectAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mObserver:Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/ObjectAdapter;->unregisterObserver(Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;)V

    .line 575
    :cond_0
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomDetailsFragment;->setAdapter(Landroid/support/v17/leanback/widget/ObjectAdapter;)V

    if-eqz p1, :cond_1

    .line 577
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mObserver:Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/ObjectAdapter;->registerObserver(Landroid/support/v17/leanback/widget/ObjectAdapter$DataObserver;)V

    :cond_1
    return-void
.end method

.method public setBackgroundType(I)V
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 646
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid background type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 640
    :cond_1
    :goto_0
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBackgroundType:I

    if-eq p1, v0, :cond_2

    .line 641
    iput p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mBackgroundType:I

    .line 642
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->updateBackground()V

    :cond_2
    return-void
.end method

.method public setFadeCompleteListener(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadeCompleteListener:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$OnFadeCompleteListener;

    return-void
.end method

.method public setFadingEnabled(Z)V
    .locals 1

    .line 223
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    if-eq p1, v0, :cond_1

    .line 224
    iput-boolean p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    if-eqz p1, :cond_0

    .line 226
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->isResumed()Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingStatus:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    sget v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    .line 227
    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_1

    .line 228
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->startFadeTimer()V

    goto :goto_0

    .line 232
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    sget v0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    const/4 p1, 0x1

    .line 233
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->fade(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setInputEventHandler(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mInputEventHandler:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;

    return-void
.end method

.method setVerticalGridViewLayout(Landroid/support/v17/leanback/widget/VerticalGridView;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 588
    :cond_0
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mPaddingBottom:I

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->setBottomPadding(Landroid/view/View;I)V

    .line 591
    iget v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mAlignPosition:I

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffset(I)V

    const/high16 v0, 0x42c80000    # 100.0f

    .line 592
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setItemAlignmentOffsetPercent(F)V

    const/4 v1, 0x0

    .line 595
    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffset(I)V

    .line 596
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignmentOffsetPercent(F)V

    const/4 v0, 0x2

    .line 597
    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setWindowAlignment(I)V

    return-void
.end method

.method protected showControlsWhenOnResume()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public tickle()V
    .locals 2

    .line 280
    iget-boolean v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mFadingEnabled:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->isResumed()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->mHandler:Landroid/os/Handler;

    sget v1, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->START_FADE_OUT:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 285
    invoke-direct {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->startFadeTimer()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 287
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->fade(Z)V

    :cond_2
    :goto_0
    return-void
.end method
