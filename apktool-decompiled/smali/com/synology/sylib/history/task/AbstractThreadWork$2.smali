.class Lcom/synology/sylib/history/task/AbstractThreadWork$2;
.super Ljava/lang/Thread;
.source "AbstractThreadWork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/task/AbstractThreadWork;->startWork()V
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

    .line 62
    iput-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$2;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$2;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-virtual {v0}, Lcom/synology/sylib/history/task/AbstractThreadWork;->onWorking()V

    .line 65
    iget-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$2;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {v0}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$200(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork$2;->this$0:Lcom/synology/sylib/history/task/AbstractThreadWork;

    invoke-static {v1}, Lcom/synology/sylib/history/task/AbstractThreadWork;->access$200(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
