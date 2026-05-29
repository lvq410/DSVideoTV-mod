.class Lcom/synology/dsvideo/PlayControlHelper$48;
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

.field final synthetic val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1114
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$48;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$48;->val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1117
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$48;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$48;->val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    aget-object p2, v1, p2

    invoke-virtual {v0, p2}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrackAndSavePlayback(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 1118
    iget-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$48;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p2}, Lcom/synology/dsvideo/PlayControlHelper;->access$2800(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 1119
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
