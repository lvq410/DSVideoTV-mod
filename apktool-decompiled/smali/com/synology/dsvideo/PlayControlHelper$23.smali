.class Lcom/synology/dsvideo/PlayControlHelper$23;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getTrackInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/TrackInfoVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 641
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$23;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/TrackInfoVo;)V
    .locals 2

    .line 643
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$23;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2102(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 644
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$23;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/TrackInfoVo;->getVideo()Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/TrackInfoVo$VideoInfo;->getProfile()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2202(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;)Ljava/lang/String;

    .line 645
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$23;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2000(Lcom/synology/dsvideo/PlayControlHelper;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 646
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$23;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    :cond_0
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 641
    check-cast p1, Lcom/synology/dsvideo/model/vo/TrackInfoVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$23;->onComplete(Lcom/synology/dsvideo/model/vo/TrackInfoVo;)V

    return-void
.end method
