.class Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;
.super Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;
.source "GroupCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/presenter/GroupCardPresenter;->createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/presenter/GroupCardPresenter;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/GroupCardPresenter;Landroid/content/Context;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/GroupCardPresenter;

    invoke-direct {p0, p2}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setSelected(Z)V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/GroupCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/GroupCardPresenter;->updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 39
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/GroupCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/GroupCardPresenter;->updateTitleTextColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 40
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/GroupCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/GroupCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/GroupCardPresenter;->updateTitleTextEllipsize(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 41
    invoke-super {p0, p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setSelected(Z)V

    return-void
.end method
