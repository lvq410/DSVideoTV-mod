.class public Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;
.super Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
.source "VideoDetailsDescriptionPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ViewHolder"
.end annotation


# instance fields
.field mCast:Landroid/widget/TextView;

.field mClassification:Landroid/widget/TextView;

.field mClassificationSplitLine:Landroid/view/View;

.field mDirector:Landroid/widget/TextView;

.field mDuration:Landroid/widget/TextView;

.field mDurationSplitLine:Landroid/view/View;

.field mGenre:Landroid/widget/TextView;

.field mGenreSplitLine:Landroid/view/View;

.field mRatingBar:Landroid/widget/RatingBar;

.field mSummary:Landroid/widget/TextView;

.field mTitle:Landroid/widget/TextView;

.field mUnwatched:Landroid/widget/TextView;

.field mWriter:Landroid/widget/TextView;

.field mYear:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;-><init>(Landroid/view/View;)V

    .line 53
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    return-void
.end method
