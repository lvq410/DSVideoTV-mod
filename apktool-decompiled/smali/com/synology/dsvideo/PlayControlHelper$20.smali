.class Lcom/synology/dsvideo/PlayControlHelper$20;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracksFromDS()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/AudioTrackVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 569
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/AudioTrackVo;)V
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/AudioTrackVo;->getTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1602(Lcom/synology/dsvideo/PlayControlHelper;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 572
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1700(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 573
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$1802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 574
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1900(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 575
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1900(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$1600(Lcom/synology/dsvideo/PlayControlHelper;)[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;->onGetAudioTrack([Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 577
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2000(Lcom/synology/dsvideo/PlayControlHelper;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 578
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$20;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    :cond_1
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 569
    check-cast p1, Lcom/synology/dsvideo/model/vo/AudioTrackVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$20;->onComplete(Lcom/synology/dsvideo/model/vo/AudioTrackVo;)V

    return-void
.end method
