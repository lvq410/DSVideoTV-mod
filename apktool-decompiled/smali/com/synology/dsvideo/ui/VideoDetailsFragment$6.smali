.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;
.super Ljava/lang/Object;
.source "VideoDetailsFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->onActivityResult(IILandroid/content/Intent;)V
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

    .line 429
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 1

    .line 432
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 433
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$6;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$100(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)V

    :cond_0
    return-void
.end method
