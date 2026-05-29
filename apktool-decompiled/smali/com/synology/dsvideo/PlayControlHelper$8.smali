.class Lcom/synology/dsvideo/PlayControlHelper$8;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getCollectionVideos(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$cacheManager:Lcom/synology/dsvideo/CacheManager;

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/CacheManager;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->val$cacheManager:Lcom/synology/dsvideo/CacheManager;

    iput-object p3, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 2

    .line 401
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->val$cacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1200(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/synology/dsvideo/CacheManager;->putCollectionVideoListCache(Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItems;)V

    .line 402
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    if-eqz v0, :cond_0

    .line 403
    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$8;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1300(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;->onGetRelatedVideos(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 399
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$8;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
