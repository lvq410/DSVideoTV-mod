.class Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;
.super Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.source "ImageCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/presenter/ImageCardPresenter;->createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/presenter/ImageCardPresenter;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/ImageCardPresenter;Landroid/content/Context;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/ImageCardPresenter;

    invoke-direct {p0, p2}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setSelected(Z)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/ImageCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/ImageCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->updateTitleTextColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 58
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/ImageCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/ImageCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/ImageCardPresenter;->updateTitleTextEllipsize(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 59
    invoke-super {p0, p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->setSelected(Z)V

    return-void
.end method
