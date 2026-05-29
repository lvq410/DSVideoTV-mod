.class Lcom/synology/dsvideo/PlayControlHelper$58;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->setWatchStatus(JLcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Ljava/lang/Void;",
        ">;"
    }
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

    .line 1330
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$58;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$58;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 1330
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$58;->onComplete(Ljava/lang/Void;)V

    return-void
.end method

.method public onComplete(Ljava/lang/Void;)V
    .locals 2

    .line 1332
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$58;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;

    if-eqz p1, :cond_0

    .line 1333
    invoke-interface {p1}, Lcom/synology/dsvideo/PlayControlHelper$SetWatchStatusListener;->onWatchStatusSet()V

    .line 1335
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$58;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$58$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$58$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$58;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V

    return-void
.end method
