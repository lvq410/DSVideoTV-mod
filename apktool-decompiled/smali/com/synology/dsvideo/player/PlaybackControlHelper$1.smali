.class Lcom/synology/dsvideo/player/PlaybackControlHelper$1;
.super Ljava/lang/Object;
.source "PlaybackControlHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/player/PlaybackControlHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$1;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$1;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->access$002(Lcom/synology/dsvideo/player/PlaybackControlHelper;Z)Z

    return-void
.end method
