.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;
.super Landroid/os/Handler;
.source "CustomPlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 168
    iget p1, p1, Landroid/os/Message;->what:I

    invoke-static {}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$600()I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$700(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$2;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;->access$800(Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment;Z)V

    :cond_0
    return-void
.end method
