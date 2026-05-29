.class final Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;
.super Ljava/lang/Object;
.source "VideoGridFragment.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnItemViewClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ItemViewClickedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$1;)V
    .locals 0

    .line 278
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;-><init>(Lcom/synology/dsvideo/ui/VideoGridFragment;)V

    return-void
.end method


# virtual methods
.method public onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V
    .locals 1

    .line 282
    iget-object p1, p1, Landroid/support/v17/leanback/widget/Presenter$ViewHolder;->view:Landroid/view/View;

    check-cast p1, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomImageCardView;->getMainImageView()Landroid/widget/ImageView;

    move-result-object p1

    .line 283
    instance-of p3, p2, Lcom/synology/dsvideo/model/VideoItem;

    if-eqz p3, :cond_0

    .line 284
    check-cast p2, Lcom/synology/dsvideo/model/VideoItem;

    .line 285
    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/VideoItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p1, p4, v0, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$300(Lcom/synology/dsvideo/ui/VideoGridFragment;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 286
    :cond_0
    instance-of p3, p2, Lcom/synology/dsvideo/model/FolderItem;

    const/4 p4, 0x0

    if-eqz p3, :cond_3

    .line 287
    check-cast p2, Lcom/synology/dsvideo/model/FolderItem;

    .line 288
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->isFolder()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 289
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$400(Lcom/synology/dsvideo/ui/VideoGridFragment;)Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    move-result-object p1

    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p3}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v17/leanback/widget/VerticalGridView;->getSelectedPosition()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->setPosition(I)V

    .line 290
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$500(Lcom/synology/dsvideo/ui/VideoGridFragment;)Ljava/util/Stack;

    move-result-object p1

    iget-object p3, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-static {p3}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$400(Lcom/synology/dsvideo/ui/VideoGridFragment;)Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    new-instance p3, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getFolderId()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p3}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$402(Lcom/synology/dsvideo/ui/VideoGridFragment;Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;)Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;

    .line 292
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1, p4}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    .line 293
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/support/v17/leanback/widget/VerticalGridView;->setSelectedPosition(I)V

    .line 294
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    goto :goto_2

    :cond_1
    const-string p3, "tvshow"

    .line 296
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getVideoType()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p3, "tvshow_episode"

    goto :goto_0

    .line 297
    :cond_2
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getVideoType()Ljava/lang/String;

    move-result-object p3

    .line 298
    :goto_0
    iget-object p4, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getVideoId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/FolderItem;->getPosterUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p1, v0, p3, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$300(Lcom/synology/dsvideo/ui/VideoGridFragment;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 300
    :cond_3
    instance-of p1, p2, Lcom/synology/dsvideo/model/GroupItem;

    if-eqz p1, :cond_5

    .line 301
    check-cast p2, Lcom/synology/dsvideo/model/GroupItem;

    const-string p1, "group_program"

    .line 302
    invoke-virtual {p2}, Lcom/synology/dsvideo/model/GroupItem;->getGroupType()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 303
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/GroupItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$602(Lcom/synology/dsvideo/ui/VideoGridFragment;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 305
    :cond_4
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p2}, Lcom/synology/dsvideo/model/GroupItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/VideoGridFragment;->access$702(Lcom/synology/dsvideo/ui/VideoGridFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 307
    :goto_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1, p4}, Lcom/synology/dsvideo/ui/VideoGridFragment;->refresh(Z)V

    .line 308
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->this$0:Lcom/synology/dsvideo/ui/VideoGridFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoGridFragment;->getVerticalGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    :cond_5
    :goto_2
    return-void
.end method

.method public bridge synthetic onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 278
    check-cast p4, Landroid/support/v17/leanback/widget/Row;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/synology/dsvideo/ui/VideoGridFragment$ItemViewClickedListener;->onItemClicked(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;Landroid/support/v17/leanback/widget/RowPresenter$ViewHolder;Landroid/support/v17/leanback/widget/Row;)V

    return-void
.end method
