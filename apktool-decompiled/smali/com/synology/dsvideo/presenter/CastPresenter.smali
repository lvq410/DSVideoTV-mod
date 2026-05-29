.class public Lcom/synology/dsvideo/presenter/CastPresenter;
.super Landroid/support/v17/leanback/widget/Presenter;
.source "CastPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/Presenter;-><init>()V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
    .locals 1

    .line 17
    instance-of v0, p2, Lcom/synology/dsvideo/model/CastItem;

    if-eqz v0, :cond_0

    .line 18
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/ui/widget/CastView;

    .line 19
    check-cast p2, Lcom/synology/dsvideo/model/CastItem;

    .line 20
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCastShort()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/ui/widget/CastView;->setTitle(Ljava/lang/String;)V

    .line 21
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/CastItem;->getCast()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/ui/widget/CastView;->setName(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;)Landroid/support/v17/leanback/widget/Presenter$ViewHolder;
    .locals 1

    .line 12
    new-instance v0, Lcom/synology/dsvideo/ui/widget/CastView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/synology/dsvideo/ui/widget/CastView;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;

    invoke-direct {p1, v0}, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public onUnbindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;)V
    .locals 0

    return-void
.end method
