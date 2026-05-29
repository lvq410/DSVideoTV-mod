.class Lcom/synology/dsvideo/PlayQueueHelper$2;
.super Ljava/lang/Object;
.source "PlayQueueHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayQueueHelper;->getTVShowEpisodes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/VideoItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayQueueHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayQueueHelper;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/synology/dsvideo/PlayQueueHelper$2;->this$0:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/synology/dsvideo/PlayQueueHelper$2;->this$0:Lcom/synology/dsvideo/PlayQueueHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayQueueHelper;->access$300(Lcom/synology/dsvideo/PlayQueueHelper;Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 58
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayQueueHelper$2;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
