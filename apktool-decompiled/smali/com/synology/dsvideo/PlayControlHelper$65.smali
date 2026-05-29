.class Lcom/synology/dsvideo/PlayControlHelper$65;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getThirdPartySubtitles(Landroid/support/v4/app/Fragment;)V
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

.field final synthetic val$fragment:Landroid/support/v4/app/Fragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v4/app/Fragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1530
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->val$fragment:Landroid/support/v4/app/Fragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 1530
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$65;->onComplete(Ljava/util/List;)V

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

    .line 1532
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2302(Lcom/synology/dsvideo/PlayControlHelper;Ljava/util/List;)Ljava/util/List;

    .line 1533
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$2400(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 1534
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$65;->val$fragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->openThirdPartyPlayer(Landroid/support/v4/app/Fragment;)V

    return-void
.end method
