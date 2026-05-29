.class Lcom/synology/dsvideo/PlayControlHelper$59;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1342
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$59;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$59;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 0

    .line 1344
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$59;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;

    if-eqz p1, :cond_0

    .line 1345
    invoke-interface {p1}, Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;->onWatchStatusSet()V

    :cond_0
    return-void
.end method
