.class Lcom/synology/dsvideo/PlayControlHelper$37;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->openHLSStream(ZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$autoFallback:Z

.field final synthetic val$forceOpenVTE:Z

.field final synthetic val$fromRemux:Z


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;ZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 851
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-boolean p2, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$fromRemux:Z

    iput-boolean p3, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$autoFallback:Z

    iput-boolean p4, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$forceOpenVTE:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 3

    .line 853
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_a

    .line 854
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result v0

    const/16 v1, 0x1bc

    const/4 v2, 0x0

    if-eq v0, v1, :cond_9

    const/16 v1, 0x1bd

    if-eq v0, v1, :cond_9

    const/16 v1, 0x1be

    if-eq v0, v1, :cond_9

    const/16 v1, 0x1bf

    if-eq v0, v1, :cond_9

    const/16 v1, 0x1c0

    if-ne v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v1, 0x1c1

    if-eq v0, v1, :cond_8

    const/16 v1, 0x1c2

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x1b7

    if-ne v0, v1, :cond_2

    .line 909
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3500(Lcom/synology/dsvideo/PlayControlHelper;I)V

    goto/16 :goto_3

    :cond_2
    const/16 v1, 0x578

    if-eq v0, v1, :cond_7

    const/16 v1, 0x579

    if-ne v0, v1, :cond_3

    goto :goto_0

    :cond_3
    const/16 v1, 0x69

    if-ne v0, v1, :cond_4

    .line 914
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$500(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/support/v4/app/Fragment;)V

    goto/16 :goto_3

    .line 916
    :cond_4
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->selectedTrackNeedRemux()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$fromRemux:Z

    if-nez v0, :cond_5

    .line 917
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$forceOpenVTE:Z

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3700(Lcom/synology/dsvideo/PlayControlHelper;Z)V

    goto/16 :goto_3

    .line 918
    :cond_5
    iget-boolean v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$autoFallback:Z

    if-eqz v0, :cond_6

    .line 919
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3200(Lcom/synology/dsvideo/PlayControlHelper;)V

    goto/16 :goto_3

    .line 921
    :cond_6
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getErrorString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$37$7;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$7;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    goto/16 :goto_3

    .line 912
    :cond_7
    :goto_0
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3600(Lcom/synology/dsvideo/PlayControlHelper;I)V

    goto/16 :goto_3

    .line 885
    :cond_8
    :goto_1
    invoke-static {v0}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object p1

    .line 886
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3300(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 887
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$5;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$5;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    const v1, 0x7f10016c

    .line 888
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$4;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$4;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    const v1, 0x7f10015a

    .line 894
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 900
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 901
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 902
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$6;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$37$6;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 907
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_3

    .line 860
    :cond_9
    :goto_2
    invoke-static {v0}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(I)Ljava/lang/String;

    move-result-object p1

    .line 861
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3300(Lcom/synology/dsvideo/PlayControlHelper;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 862
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$2;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    const v1, 0x7f10010d

    .line 863
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$1;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    const v1, 0x7f100140

    .line 869
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 875
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 876
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 877
    new-instance v0, Lcom/synology/dsvideo/PlayControlHelper$37$3;

    invoke-direct {v0, p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$37$3;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 882
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_3

    .line 929
    :cond_a
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/synology/dsvideo/PlayControlHelper$37$8;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/PlayControlHelper$37$8;-><init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V

    invoke-static {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3800(Lcom/synology/dsvideo/PlayControlHelper;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_3
    return-void
.end method
