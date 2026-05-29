.class Lcom/synology/dsvideo/PlayControlHelper$44;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openRawStream()V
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

    .line 1043
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 2

    .line 1045
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_3

    .line 1046
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 1048
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/support/v4/app/Fragment;)V

    goto :goto_1

    :cond_0
    const/16 v0, 0x578

    if-eq p1, v0, :cond_2

    const/16 v0, 0x579

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 1053
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$44$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$44$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$44;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_1

    .line 1051
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3600(Lcom/synology/dsvideo/PlayControlHelper;I)V

    goto :goto_1

    .line 1060
    :cond_3
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$44$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$44$2;-><init>(Lcom/synology/dsvideo/PlayControlHelper$44;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_1
    return-void
.end method
