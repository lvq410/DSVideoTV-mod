.class Lcom/synology/dsvideo/PlayControlHelper$38;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->reOpenRemuxStream(Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;)V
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

    .line 942
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$38;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStreamClosed()V
    .locals 2

    .line 944
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$38;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3900(Lcom/synology/dsvideo/PlayControlHelper;ZZ)V

    return-void
.end method
