.class Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;
.super Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;
.source "FolderCardPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/presenter/FolderCardPresenter;->createImageCardView(Landroid/content/Context;)Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/presenter/FolderCardPresenter;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/FolderCardPresenter;Landroid/content/Context;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/FolderCardPresenter;

    invoke-direct {p0, p2}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setSelected(Z)V
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/FolderCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->updateCardBackgroundColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 52
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/FolderCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->updateTitleTextColor(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 53
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/FolderCardPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/FolderCardPresenter;

    invoke-virtual {v0, p0, p1}, Lcom/synology/dsvideo/presenter/FolderCardPresenter;->updateTitleTextEllipsize(Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;Z)V

    .line 54
    invoke-super {p0, p1}, Lcom/synology/dsvideo/ui/widget/PreviewImageCardView;->setSelected(Z)V

    return-void
.end method
