.class public abstract Lcom/synology/sylib/history/task/AbstractThreadWork;
.super Ljava/lang/Object;
.source "AbstractThreadWork.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ThreadWork"

.field private static final WORK_COMPLETED:I = 0x1


# instance fields
.field private transient forceEnd:Z

.field private mCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field private mDialog:Landroid/app/ProgressDialog;

.field private mWork:Ljava/lang/Thread;

.field private msgHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->forceEnd:Z

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->msgHandler:Landroid/os/Handler;

    .line 26
    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    .line 27
    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mWork:Ljava/lang/Thread;

    .line 28
    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    .line 31
    new-instance v0, Lcom/synology/sylib/history/task/AbstractThreadWork$1;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/task/AbstractThreadWork$1;-><init>(Lcom/synology/sylib/history/task/AbstractThreadWork;)V

    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->msgHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/history/task/AbstractThreadWork;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->forceEnd:Z

    return p0
.end method

.method static synthetic access$100(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/app/ProgressDialog;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/synology/sylib/history/task/AbstractThreadWork;Landroid/app/ProgressDialog;)Landroid/app/ProgressDialog;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/synology/sylib/history/task/AbstractThreadWork;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->msgHandler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public endThread()V
    .locals 1

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->forceEnd:Z

    .line 102
    iget-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mWork:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public isForceEnd()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->forceEnd:Z

    return v0
.end method

.method public onComplete()V
    .locals 0

    return-void
.end method

.method public abstract onWorking()V
.end method

.method public postWork()V
    .locals 0

    return-void
.end method

.method public preWork()V
    .locals 0

    return-void
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-void
.end method

.method public setProgressDialog(Landroid/app/ProgressDialog;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    return-void
.end method

.method public sleep(J)V
    .locals 0

    .line 136
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "ThreadWork"

    .line 138
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public final startWork()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1

    .line 51
    iget-object v1, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 52
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 57
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    :catch_0
    :cond_1
    invoke-virtual {p0}, Lcom/synology/sylib/history/task/AbstractThreadWork;->preWork()V

    .line 62
    new-instance v0, Lcom/synology/sylib/history/task/AbstractThreadWork$2;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/task/AbstractThreadWork$2;-><init>(Lcom/synology/sylib/history/task/AbstractThreadWork;)V

    iput-object v0, p0, Lcom/synology/sylib/history/task/AbstractThreadWork;->mWork:Ljava/lang/Thread;

    .line 68
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
