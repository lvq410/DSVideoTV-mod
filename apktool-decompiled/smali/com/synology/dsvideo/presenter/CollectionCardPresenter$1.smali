.class Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;
.super Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;
.source "CollectionCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/presenter/CollectionCardPresenter;->createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/presenter/CollectionCardPresenter;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/CollectionCardPresenter;Landroid/content/Context;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/CollectionCardPresenter;

    invoke-direct {p0, p2}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setSelected(Z)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/CollectionCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/CollectionCardPresenter;->updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 42
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/CollectionCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/CollectionCardPresenter;->updateTitleTextColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 43
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/CollectionCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/CollectionCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/CollectionCardPresenter;->updateTitleTextEllipsize(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 44
    invoke-super {p0, p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setSelected(Z)V

    return-void
.end method
