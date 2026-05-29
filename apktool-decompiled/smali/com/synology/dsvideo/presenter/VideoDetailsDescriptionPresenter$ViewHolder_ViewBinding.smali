.class public Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder_ViewBinding;
.super Ljava/lang/Object;
.source "VideoDetailsDescriptionPresenter$ViewHolder_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;Landroid/view/View;)V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    const-string v0, "field \'mTitle\'"

    .line 23
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0179

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const-string v0, "field \'mYear\'"

    .line 24
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0198

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    const v0, 0x7f0a0094

    const-string v1, "field \'mGenreSplitLine\'"

    .line 25
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenreSplitLine:Landroid/view/View;

    const-string v0, "field \'mGenre\'"

    .line 26
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0093

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    const v0, 0x7f0a007f

    const-string v1, "field \'mDurationSplitLine\'"

    .line 27
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDurationSplitLine:Landroid/view/View;

    const-string v0, "field \'mDuration\'"

    .line 28
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a007e

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDuration:Landroid/widget/TextView;

    const v0, 0x7f0a0050

    const-string v1, "field \'mClassificationSplitLine\'"

    .line 29
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassificationSplitLine:Landroid/view/View;

    const-string v0, "field \'mClassification\'"

    .line 30
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a004f

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassification:Landroid/widget/TextView;

    const-string v0, "field \'mSummary\'"

    .line 31
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a016b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    const-string v0, "field \'mDirector\'"

    .line 32
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a007b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDirector:Landroid/widget/TextView;

    const-string v0, "field \'mWriter\'"

    .line 33
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0197

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mWriter:Landroid/widget/TextView;

    const-string v0, "field \'mCast\'"

    .line 34
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0047

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mCast:Landroid/widget/TextView;

    const-string v0, "field \'mRatingBar\'"

    .line 35
    const-class v1, Landroid/widget/RatingBar;

    const v2, 0x7f0a0132

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RatingBar;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mRatingBar:Landroid/widget/RatingBar;

    const-string v0, "field \'mUnwatched\'"

    .line 36
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a018a

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mUnwatched:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    .line 46
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    .line 47
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    .line 48
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenreSplitLine:Landroid/view/View;

    .line 49
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    .line 50
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDurationSplitLine:Landroid/view/View;

    .line 51
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDuration:Landroid/widget/TextView;

    .line 52
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassificationSplitLine:Landroid/view/View;

    .line 53
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassification:Landroid/widget/TextView;

    .line 54
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    .line 55
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDirector:Landroid/widget/TextView;

    .line 56
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mWriter:Landroid/widget/TextView;

    .line 57
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mCast:Landroid/widget/TextView;

    .line 58
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mRatingBar:Landroid/widget/RatingBar;

    .line 59
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mUnwatched:Landroid/widget/TextView;

    return-void

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
