.class Lcom/synology/dsvideo/PlayControlHelper$56;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->closeStream(Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1305
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$56;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$56;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 1307
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$56;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$2902(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/StreamInfoVo;)Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    .line 1308
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$56;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;

    if-eqz p1, :cond_0

    .line 1309
    invoke-interface {p1}, Lcom/synology/dsvideo/PlayControlHelper$CloseStreamListener;->onStreamClosed()V

    :cond_0
    return-void
.end method
