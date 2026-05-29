.class Lcom/synology/dsvideo/PlayControlHelper$61;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->setIsWatched(Z)V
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


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1362
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$61;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 1362
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$61;->onComplete(Ljava/lang/Void;)V

    return-void
.end method

.method public onComplete(Ljava/lang/Void;)V
    .locals 2

    .line 1364
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$61;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$61$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$61$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$61;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V

    return-void
.end method
