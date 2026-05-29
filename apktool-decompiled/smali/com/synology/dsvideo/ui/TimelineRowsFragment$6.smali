.class Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;
.super Ljava/lang/Object;
.source "TimelineRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/TimelineRowsFragment;->loadHomeVideos()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/VideoItems;)V
    .locals 3

    .line 198
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItems;->getItems()Ljava/util/List;

    move-result-object p1

    .line 199
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    new-instance v1, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$702(Lcom/synology/dsvideo/ui/TimelineRowsFragment;Ljava/util/Map;)Ljava/util/Map;

    .line 200
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem;

    .line 201
    iget-object v1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$700(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 203
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;->this$0:Lcom/synology/dsvideo/ui/TimelineRowsFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment;->access$600(Lcom/synology/dsvideo/ui/TimelineRowsFragment;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 196
    check-cast p1, Lcom/synology/dsvideo/model/VideoItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TimelineRowsFragment$6;->onComplete(Lcom/synology/dsvideo/model/VideoItems;)V

    return-void
.end method
