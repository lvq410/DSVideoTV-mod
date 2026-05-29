.class Lcom/synology/dsvideo/PlayControlHelper$41;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openRemuxStream(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$autoFallback:Z

.field final synthetic val$forceOpenVTE:Z


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 969
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-boolean p2, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->val$forceOpenVTE:Z

    iput-boolean p3, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->val$autoFallback:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 3

    .line 971
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_8

    .line 972
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result v0

    const/16 v1, 0x1c1

    if-eq v0, v1, :cond_7

    const/16 v1, 0x1c2

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v1, 0x1b7

    if-ne v0, v1, :cond_1

    .line 999
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3500(Lcom/synology/dsvideo/PlayControlHelper;I)V

    goto/16 :goto_2

    :cond_1
    const/16 v1, 0x69

    if-ne v0, v1, :cond_2

    .line 1001
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/support/v4/app/Fragment;)V

    goto/16 :goto_2

    :cond_2
    const/16 v1, 0x578

    if-eq v0, v1, :cond_6

    const/16 v1, 0x579

    if-ne v0, v1, :cond_3

    goto :goto_0

    :cond_3
    const/16 v1, 0x1a5

    if-ne v0, v1, :cond_4

    .line 1005
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4000(Lcom/synology/dsvideo/PlayControlHelper;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1006
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->val$forceOpenVTE:Z

    const/4 v1, 0x1

    iget-boolean v2, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->val$autoFallback:Z

    invoke-static {p1, v0, v1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$3400(Lcom/synology/dsvideo/PlayControlHelper;ZZZ)V

    goto :goto_2

    .line 1007
    :cond_4
    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->val$autoFallback:Z

    if-eqz v0, :cond_5

    .line 1008
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3200(Lcom/synology/dsvideo/PlayControlHelper;)V

    goto :goto_2

    .line 1010
    :cond_5
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getErrorString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$41$4;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$41$4;-><init>(Lcom/synology/dsvideo/PlayControlHelper$41;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    goto :goto_2

    .line 1004
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3600(Lcom/synology/dsvideo/PlayControlHelper;I)V

    goto :goto_2

    .line 975
    :cond_7
    :goto_1
    invoke-static {v0}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object p1

    .line 976
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3300(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 977
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$41$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$41$2;-><init>(Lcom/synology/dsvideo/PlayControlHelper$41;)V

    const v1, 0x7f10016c

    .line 978
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$41$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$41$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$41;)V

    const v1, 0x7f10015a

    .line 984
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 990
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 991
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 992
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$41$3;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$41$3;-><init>(Lcom/synology/dsvideo/PlayControlHelper$41;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 997
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_2

    .line 1017
    :cond_8
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$41;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$41$5;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$41$5;-><init>(Lcom/synology/dsvideo/PlayControlHelper$41;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_2
    return-void
.end method
