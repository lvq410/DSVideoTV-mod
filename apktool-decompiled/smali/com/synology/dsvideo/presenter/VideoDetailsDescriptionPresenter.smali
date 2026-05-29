.class public Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;
.super Landroid/support/v17/leanback/widget/Presenter;
.source "VideoDetailsDescriptionPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;,
        Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;
    }
.end annotation


# instance fields
.field private mCallbacks:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/Presenter;-><init>()V

    if-eqz p1, :cond_0

    .line 65
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;->mCallbacks:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;)Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;->mCallbacks:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;

    return-object p0
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 5

    .line 78
    instance-of v0, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_a

    .line 79
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 80
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v0

    .line 81
    move-object v1, p1

    check-cast v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    const-string v2, "tvshow_episode"

    .line 83
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 84
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getTagline()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 85
    :goto_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 86
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f100197

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 88
    :cond_1
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x3

    .line 90
    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getGenreStringWithLimit(I)Ljava/lang/String;

    move-result-object p1

    .line 91
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 92
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenreSplitLine:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 94
    :cond_2
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassificationSplitLine:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 96
    :goto_1
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getCertificate()Ljava/lang/String;

    move-result-object p1

    .line 98
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 99
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassificationSplitLine:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 101
    :cond_3
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassificationSplitLine:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 103
    :goto_2
    iget-object v2, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mClassification:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4

    goto :goto_3

    .line 108
    :cond_4
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_4

    .line 106
    :cond_5
    :goto_3
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 110
    :goto_4
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    new-instance v2, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;

    invoke-direct {v2, p0, p2}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;Lcom/synology/dsvideo/model/VideoItem;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDirector:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getDirectorString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mWriter:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getWriterString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mCast:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getActorString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getFiles()[Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object p1

    .line 122
    array-length v0, p1

    if-lez v0, :cond_6

    .line 123
    aget-object p1, p1, v4

    .line 124
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;

    move-result-object p1

    .line 125
    iget-object v0, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDuration:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDurationSplitLine:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5

    .line 128
    :cond_6
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mDurationSplitLine:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 130
    :goto_5
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    new-instance v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;

    invoke-direct {v0, p0, v1}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;-><init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 136
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getRating()F

    move-result p1

    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    const/4 p1, 0x0

    .line 141
    :cond_7
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "tv_record"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 143
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mRatingBar:Landroid/widget/RatingBar;

    invoke-virtual {p1, v3}, Landroid/widget/RatingBar;->setVisibility(I)V

    goto :goto_6

    .line 145
    :cond_8
    iget-object v0, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mRatingBar:Landroid/widget/RatingBar;

    invoke-virtual {v0, v4}, Landroid/widget/RatingBar;->setVisibility(I)V

    .line 146
    iget-object v0, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mRatingBar:Landroid/widget/RatingBar;

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    invoke-virtual {v0, p1}, Landroid/widget/RatingBar;->setRating(F)V

    .line 148
    :goto_6
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->isUnWatched()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 149
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mUnwatched:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 151
    :cond_9
    iget-object p1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mUnwatched:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_a
    :goto_7
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 3

    .line 71
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00b2

    const/4 v2, 0x0

    .line 72
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 73
    new-instance v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 0

    return-void
.end method
