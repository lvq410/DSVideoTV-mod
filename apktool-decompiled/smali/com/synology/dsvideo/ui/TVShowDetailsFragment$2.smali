.class Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;
.super Ljava/lang/Object;
.source "TVShowDetailsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->getVideoInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$402(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)Lcom/synology/dsvideo/model/VideoItem;

    .line 196
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$500(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$400(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->setItem(Ljava/lang/Object;)V

    .line 197
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$600(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$400(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    .line 198
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/TVShowDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment;->access$700(Lcom/synology/dsvideo/ui/TVShowDetailsFragment;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 193
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsFragment$2;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
