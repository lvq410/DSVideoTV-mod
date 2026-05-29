.class Lcom/synology/dsvideo/PlayControlHelper$2;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getVideoInfo(ZLcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V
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

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/CacheManager;Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->val$cacheManager:Lcom/synology/dsvideo/CacheManager;

    iput-object p3, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 3

    .line 185
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/model/VideoItem;

    .line 186
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->val$cacheManager:Lcom/synology/dsvideo/CacheManager;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$100(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$000(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p1}, Lcom/synology/dsvideo/CacheManager;->putVideoItemCache(Ljava/lang/String;Ljava/lang/String;Lcom/synology/dsvideo/model/VideoItem;)V

    .line 187
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$302(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/VideoItem;)Lcom/synology/dsvideo/model/VideoItem;

    .line 189
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;

    if-eqz p1, :cond_0

    .line 190
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper$GetVideoInfoListener;->onGetVideoInfo(Lcom/synology/dsvideo/model/VideoItem;)V

    .line 192
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$2;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$402(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 183
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$2;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
