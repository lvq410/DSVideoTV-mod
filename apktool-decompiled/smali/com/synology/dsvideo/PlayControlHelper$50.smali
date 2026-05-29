.class Lcom/synology/dsvideo/PlayControlHelper$50;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->resumePlayBackThenOpenStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1228
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$50;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStreamClosed()V
    .locals 1

    .line 1230
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$50;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4400(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method
