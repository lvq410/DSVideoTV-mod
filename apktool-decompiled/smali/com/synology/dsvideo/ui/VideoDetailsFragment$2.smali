.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getVideoInfo(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectLargestFile()V

    .line 220
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$100(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 221
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$2;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$300(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/BackgroundHelper;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem;->getBackdropUrl()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/BackgroundHelper;->loadBackgroundDrawable(Ljava/lang/String;Z)V

    return-void
.end method
