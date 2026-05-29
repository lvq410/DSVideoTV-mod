.class public Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder_ViewBinding;
.super Ljava/lang/Object;
.source "TVShowDetailsDescriptionPresenter$ViewHolder_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;Landroid/view/View;)V
    .locals 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;

    const-string v0, "field \'mTitle\'"

    .line 22
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0179

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const-string v0, "field \'mYear\'"

    .line 23
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0198

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    const-string v0, "field \'mGenre\'"

    .line 24
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0093

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    const-string v0, "field \'mSummary\'"

    .line 25
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a016b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 33
    iput-object v1, p0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder_ViewBinding;->target:Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;

    .line 35
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mTitle:Landroid/widget/TextView;

    .line 36
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mYear:Landroid/widget/TextView;

    .line 37
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mGenre:Landroid/widget/TextView;

    .line 38
    iput-object v1, v0, Lcom/synology/dsvideo/presenter/TVShowDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    return-void

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
