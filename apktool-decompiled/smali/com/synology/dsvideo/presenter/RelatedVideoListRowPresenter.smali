.class public Lcom/synology/dsvideo/presenter/RelatedVideoListRowPresenter;
.super Landroid/support/v17/leanback/widget/ListRowPresenter;
.source "RelatedVideoListRowPresenter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/support/v17/leanback/widget/ListRowPresenter;-><init>()V

    return-void
.end method


# virtual methods
.method protected onBindRowViewHolder(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 11
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/widget/ListRowPresenter;->onBindRowViewHolder(Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V

    .line 13
    check-cast p1, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;

    .line 14
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/ListRowPresenter$ViewHolder;->getGridView()Landroid/support/v17/leanback/widget/HorizontalGridView;

    move-result-object p1

    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/PlayControlHelper;->getRelatedVideoInitIndex()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/support/v17/leanback/widget/HorizontalGridView;->setSelectedPosition(I)V

    return-void
.end method
