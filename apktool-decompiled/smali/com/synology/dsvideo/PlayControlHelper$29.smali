.class Lcom/synology/dsvideo/PlayControlHelper$29;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->searchSubtitle(Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 704
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$29;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$29;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;)V
    .locals 3

    .line 706
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 707
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;->getSubtitles()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    .line 708
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->isDownloaded()Z

    move-result v2

    if-nez v2, :cond_0

    .line 709
    new-instance v2, Lcom/synology/dsvideo/model/SubtitleSearchItem;

    invoke-direct {v2, v1}, Lcom/synology/dsvideo/model/SubtitleSearchItem;-><init>(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 712
    :cond_1
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$29;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$2702(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;

    .line 713
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$29;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;

    if-eqz p1, :cond_2

    .line 714
    invoke-interface {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;->onSubtitleSearch(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 704
    check-cast p1, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$29;->onComplete(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;)V

    return-void
.end method
