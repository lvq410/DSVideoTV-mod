.class Lcom/synology/dsvideo/PlayControlHelper$14;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getTVShowEpisodes(Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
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

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 4

    .line 465
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getSeason()I

    move-result v0

    .line 466
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 467
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/dsvideo/model/VideoItem;

    .line 468
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/VideoItem;->getSeason()I

    move-result v3

    if-ne v3, v0, :cond_0

    .line 469
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 472
    :cond_1
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    const/4 p1, 0x0

    .line 473
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 474
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 475
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v3}, Lcom/synology/dsvideo/PlayControlHelper;->access$000(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$100(Lcom/synology/dsvideo/PlayControlHelper;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 476
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1502(Lcom/synology/dsvideo/PlayControlHelper;I)I

    goto :goto_2

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 480
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$14;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    if-eqz p1, :cond_4

    .line 481
    invoke-interface {p1, v1}, Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;->onGetRelatedVideos(Ljava/util/List;)V

    :cond_4
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 463
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$14;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
