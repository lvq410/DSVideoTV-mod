.class Lcom/synology/dsvideo/PlayControlHelper$21;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracksFromDS()V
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

    .line 582
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$21;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 2

    .line 584
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$21;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 585
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_0

    .line 586
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 588
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$21;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/support/v4/app/Fragment;)V

    :cond_0
    return-void
.end method
