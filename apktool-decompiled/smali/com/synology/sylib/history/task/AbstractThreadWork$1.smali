.class Lcom/synology/sylib/history/task/AbstractThreadWork$1;
.super Landroid/os/Handler;
.source "AbstractThreadWork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/task/AbstractThreadWork;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/task/AbstractThreadWork;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    const/4 v0, 0x1

    .line 33
    iget p1, p1, Landroid/os/Message;->what:I

    if-ne v0, p1, :cond_1

    .line 34
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-virtual {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->postWork()V

    .line 35
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$000(Lcom/synology/sylib/history/task/AbstractThreadWork;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 36
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-virtual {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->onComplete()V

    .line 39
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$100(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/app/ProgressDialog;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$100(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 40
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {p1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$100(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/app/ProgressDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 41
    iget-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$102(Lcom/synology/sylib/history/task/AbstractThreadWork;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
