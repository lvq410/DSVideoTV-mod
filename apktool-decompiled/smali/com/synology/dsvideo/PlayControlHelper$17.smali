.class Lcom/synology/dsvideo/PlayControlHelper$17;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getNearDateVideos(Ljava/lang/String;Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;)V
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

    .line 501
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$17;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$17;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 5

    .line 503
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 504
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 506
    new-instance v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v1, v3, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 508
    new-instance v2, Lcom/synology/dsvideo/PlayControlHelper$17$1;

    invoke-direct {v2, p0, v1}, Lcom/synology/dsvideo/PlayControlHelper$17$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$17;Ljava/text/SimpleDateFormat;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 521
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 522
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/VideoItem;

    .line 523
    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper$17;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v4}, Lcom/synology/dsvideo/PlayControlHelper;->access$300(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v2, 0x1

    const/4 v3, 0x1

    :goto_2
    const/4 v4, 0x3

    if-gt v3, v4, :cond_3

    sub-int v4, v1, v3

    if-gez v4, :cond_2

    goto :goto_3

    .line 534
    :cond_2
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/model/VideoItem;

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    const/4 v3, 0x7

    if-gt v2, v3, :cond_5

    add-int v3, v1, v2

    .line 539
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_4

    goto :goto_4

    .line 542
    :cond_4
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/model/VideoItem;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 544
    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$17;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;

    if-eqz v0, :cond_6

    .line 545
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$GetRelatedVideosListener;->onGetRelatedVideos(Ljava/util/List;)V

    :cond_6
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 501
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$17;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
