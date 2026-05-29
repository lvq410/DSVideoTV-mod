.class Lcom/synology/dsvideo/PlayControlHelper$40;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/StreamInfoVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 963
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$40;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V
    .locals 1

    .line 965
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$40;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2902(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/StreamInfoVo;)Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    .line 966
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$40;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3000(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 963
    check-cast p1, Lcom/synology/dsvideo/model/vo/StreamInfoVo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$40;->onComplete(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V

    return-void
.end method
