.class Lcom/synology/dsvideo/PlayControlHelper$5;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getPlaybackSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$702(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;)Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    .line 303
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 304
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$900(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 305
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1000(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 306
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$5;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1100(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 300
    check-cast p1, Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$5;->onComplete(Lcom/synology/dsvideo/model/vo/PlaybackSettingVo;)V

    return-void
.end method
