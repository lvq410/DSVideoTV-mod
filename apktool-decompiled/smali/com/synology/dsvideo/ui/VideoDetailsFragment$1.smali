.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "VideoDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;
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

    .line 112
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 115
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 116
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$1;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$000(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p2

    invoke-virtual {p2}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoItem()Lcom/synology/dsvideo/model/VideoItem;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$100(Lcom/synology/dsvideo/ui/VideoDetailsFragment;Lcom/synology/dsvideo/model/VideoItem;)V

    :cond_0
    return-void
.end method
