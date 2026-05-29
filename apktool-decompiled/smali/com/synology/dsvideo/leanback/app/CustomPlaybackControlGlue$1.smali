.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$1;
.super Landroid/os/Handler;
.source "CustomPlaybackControlGlue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 188
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    .line 189
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$1;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->access$000(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V

    :cond_0
    return-void
.end method
