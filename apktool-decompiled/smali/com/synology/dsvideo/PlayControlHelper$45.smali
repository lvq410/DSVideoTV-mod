.class Lcom/synology/dsvideo/PlayControlHelper$45;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->handleNotSupportAudioTrack(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1082
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1084
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$4100(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$4100(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p2}, Lcom/synology/dsvideo/PlayControlHelper;->access$4200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object p2

    if-eq p1, p2, :cond_0

    .line 1085
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$4100(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrackAndSavePlayback(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 1086
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2800(Lcom/synology/dsvideo/PlayControlHelper;)V

    goto :goto_0

    .line 1088
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$45;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3100(Lcom/synology/dsvideo/PlayControlHelper;)V

    :goto_0
    return-void
.end method
