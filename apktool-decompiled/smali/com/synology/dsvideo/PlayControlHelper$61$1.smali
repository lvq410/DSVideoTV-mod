.class Lcom/synology/dsvideo/PlayControlHelper$61$1;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper$61;->onComplete(Ljava/lang/Void;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/PlayControlHelper$61;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper$61;)V
    .locals 0

    .line 1364
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$61$1;->this$1:Lcom/synology/dsvideo/PlayControlHelper$61;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 1

    .line 1366
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$61$1;->this$1:Lcom/synology/dsvideo/PlayControlHelper$61;

    iget-object v0, v0, Lcom/synology/dsvideo/PlayControlHelper$61;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$4600(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/VideoItem;)V

    return-void
.end method
