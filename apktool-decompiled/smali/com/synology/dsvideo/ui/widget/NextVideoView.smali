.class public Lcom/synology/dsvideo/ui/widget/NextVideoView;
.super Ljava/lang/Object;
.source "NextVideoView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;
    }
.end annotation


# static fields
.field private static final ANIMATION_TIME:I = 0x2710


# instance fields
.field private mAutoPlayListener:Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;

.field private mCircle:Lcom/synology/dsvideo/ui/widget/Circle;

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private mHandler:Landroid/os/Handler;

.field private mNextVideoView:Landroid/view/View;

.field private mPlay:Landroid/widget/ImageView;

.field private mPoster:Landroid/widget/ImageView;

.field private mTitleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/support/v4/app/Fragment;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mHandler:Landroid/os/Handler;

    .line 34
    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mFragment:Landroid/support/v4/app/Fragment;

    .line 35
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mNextVideoView:Landroid/view/View;

    const p2, 0x7f0a010b

    .line 36
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mTitleView:Landroid/widget/TextView;

    const p2, 0x7f0a010a

    .line 37
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPoster:Landroid/widget/ImageView;

    const p2, 0x7f0a004d

    .line 38
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/ui/widget/Circle;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mCircle:Lcom/synology/dsvideo/ui/widget/Circle;

    const p2, 0x7f0a011f

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPlay:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/widget/NextVideoView;)Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mAutoPlayListener:Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;

    return-object p0
.end method

.method private clearAnimationAndCallbacks()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPlay:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 87
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mCircle:Lcom/synology/dsvideo/ui/widget/Circle;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/widget/Circle;->clearAnimation()V

    .line 88
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mNextVideoView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 70
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->clearAnimationAndCallbacks()V

    :cond_0
    return-void
.end method

.method public isShow()Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mNextVideoView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onNextPressed()V
    .locals 3

    .line 79
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->clearAnimationAndCallbacks()V

    .line 80
    new-instance v0, Landroid/view/animation/ScaleAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3f666666    # 0.9f

    invoke-direct {v0, v1, v2, v1, v2}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    const-wide/16 v1, 0x64

    .line 81
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 82
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPlay:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public setAutoPlayListener(Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mAutoPlayListener:Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;

    return-void
.end method

.method public show(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 5

    .line 47
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mNextVideoView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 48
    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->clearAnimationAndCallbacks()V

    .line 49
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPoster:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 51
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/support/v4/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 52
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mPoster:Landroid/widget/ImageView;

    .line 53
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 54
    new-instance v0, Lcom/synology/dsvideo/CircleAngleAnimation;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mCircle:Lcom/synology/dsvideo/ui/widget/Circle;

    const/16 v2, 0x168

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/CircleAngleAnimation;-><init>(Lcom/synology/dsvideo/ui/widget/Circle;I)V

    const-wide/16 v1, 0x2710

    .line 55
    invoke-virtual {v0, v1, v2}, Lcom/synology/dsvideo/CircleAngleAnimation;->setDuration(J)V

    .line 56
    iget-object v3, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/synology/dsvideo/ui/widget/NextVideoView$1;

    invoke-direct {v4, p0}, Lcom/synology/dsvideo/ui/widget/NextVideoView$1;-><init>(Lcom/synology/dsvideo/ui/widget/NextVideoView;)V

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    iget-object v1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mTitleView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView;->mCircle:Lcom/synology/dsvideo/ui/widget/Circle;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/Circle;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
