.class Lcom/synology/dsvideo/ui/widget/NextVideoView$1;
.super Ljava/lang/Object;
.source "NextVideoView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/widget/NextVideoView;->show(Lcom/synology/dsvideo/model/VideoItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/NextVideoView;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/widget/NextVideoView;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView$1;->this$0:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView$1;->this$0:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->access$000(Lcom/synology/dsvideo/ui/widget/NextVideoView;)Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/NextVideoView$1;->this$0:Lcom/synology/dsvideo/ui/widget/NextVideoView;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView;->access$000(Lcom/synology/dsvideo/ui/widget/NextVideoView;)Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/synology/dsvideo/ui/widget/NextVideoView$AutoPlayListener;->onAutoPlay()V

    :cond_0
    return-void
.end method
