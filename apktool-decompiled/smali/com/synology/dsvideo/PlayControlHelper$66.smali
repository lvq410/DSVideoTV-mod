.class Lcom/synology/dsvideo/PlayControlHelper$66;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getThirdPartySubtitles(Landroid/support/v4/app/Fragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 1537
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$66;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$66;->val$fragment:Landroid/support/v4/app/Fragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 1539
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_0

    .line 1540
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 1542
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$66;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/support/v4/app/Fragment;)V

    .line 1545
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$66;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$66;->val$fragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->openThirdPartyPlayer(Landroid/support/v4/app/Fragment;)V

    return-void
.end method
