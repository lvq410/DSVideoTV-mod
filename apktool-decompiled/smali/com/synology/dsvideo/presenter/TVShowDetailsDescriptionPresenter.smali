.class public Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;
.super Landroid/support/v17/leanback/widget/Presenter;
.source "TVShowDetailsDescriptionPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;,
        Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;
    }
.end annotation


# instance fields
.field private mCallbacks:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/Presenter;-><init>()V

    if-eqz p1, :cond_0

    .line 52
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;->mCallbacks:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;)Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;->mCallbacks:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$Callbacks;

    return-object p0
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 3

    .line 65
    instance-of v0, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz v0, :cond_2

    .line 66
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 67
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getAdditional()Lcom/synology/dsvideo/model/VideoItem$Additional;

    move-result-object v0

    .line 68
    check-cast p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;

    .line 70
    iget-object v1, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v1, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getDate()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v1, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getGenreStringWithLimit(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v1, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$Additional;->getSummary()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 77
    :cond_0
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 75
    :cond_1
    :goto_0
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 79
    :goto_1
    iget-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    new-instance v1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$1;

    invoke-direct {v1, p0, p2}, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$1;-><init>(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;Lcom/synology/dsvideo/model/VideoItem;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object p2, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    new-instance v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$2;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$2;-><init>(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter;Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 3

    .line 58
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c00b0

    const/4 v2, 0x0

    .line 59
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 60
    new-instance v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 0

    return-void
.end method
