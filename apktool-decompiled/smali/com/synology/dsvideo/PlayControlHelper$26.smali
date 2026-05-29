.class Lcom/synology/dsvideo/PlayControlHelper$26;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getSubtitles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Ljava/util/List<",
        "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 670
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$26;->onComplete(Ljava/util/List;)V

    return-void
.end method

.method public onComplete(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
            ">;)V"
        }
    .end annotation

    .line 672
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2302(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;

    .line 673
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2400(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 674
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2500(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 675
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$2602(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 676
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2000(Lcom/synology/dsvideo/PlayControlHelper;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 677
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$26;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    :cond_0
    return-void
.end method
