.class public abstract Lcom/synology/sylib/net/NetworkTask;
.super Landroid/os/AsyncTask;
.source "NetworkTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/net/NetworkTask$OnFinishListener;,
        Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;,
        Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;,
        Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;,
        Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;,
        Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Params:",
        "Ljava/lang/Object;",
        "Progress:",
        "Ljava/lang/Object;",
        "Result:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/os/AsyncTask<",
        "TParams;TProgress;TResult;>;"
    }
.end annotation


# instance fields
.field private mCompleteListener:Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
            "TResult;>;"
        }
    .end annotation
.end field

.field private mException:Ljava/lang/Exception;

.field private mExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

.field private mFinishListener:Lcom/synology/sylib/net/NetworkTask$OnFinishListener;

.field private mGenericExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

.field private mIOException:Ljava/io/IOException;

.field private mIOExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;

.field private mIsAborted:Z

.field private mIsCompleted:Z

.field private mPreExecuteListener:Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;

.field private mProgressUpdateListener:Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener<",
            "TProgress;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 87
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsCompleted:Z

    .line 42
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsAborted:Z

    return-void
.end method


# virtual methods
.method public abort()V
    .locals 1

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsAborted:Z

    .line 95
    invoke-virtual {p0, v0}, Lcom/synology/sylib/net/NetworkTask;->cancel(Z)Z

    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TParams;)TResult;"
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/synology/sylib/net/NetworkTask;->isCancelled()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return-object v0

    .line 133
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/synology/sylib/net/NetworkTask;->doNetworkAction()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 139
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 140
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mException:Ljava/lang/Exception;

    return-object v0

    :catch_1
    move-exception p1

    .line 135
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 136
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mIOException:Ljava/io/IOException;

    return-object v0
.end method

.method protected abstract doNetworkAction()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public isAborted()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsAborted:Z

    return v0
.end method

.method public isCompleted()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsCompleted:Z

    return v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 159
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 161
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsCompleted:Z

    .line 162
    invoke-virtual {p0}, Lcom/synology/sylib/net/NetworkTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/synology/sylib/net/NetworkTask;->isAborted()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIOException:Ljava/io/IOException;

    if-eqz v0, :cond_2

    .line 167
    invoke-virtual {p0, v0}, Lcom/synology/sylib/net/NetworkTask;->onPostFault(Ljava/lang/Exception;)V

    .line 168
    iget-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mIOExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;

    if-eqz p1, :cond_1

    .line 169
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIOException:Ljava/io/IOException;

    invoke-interface {p1, v0}, Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;->onIOException(Ljava/io/IOException;)V

    .line 171
    :cond_1
    iget-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mGenericExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

    if-eqz p1, :cond_5

    .line 172
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIOException:Ljava/io/IOException;

    invoke-interface {p1, v0}, Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;->onException(Ljava/lang/Exception;)V

    goto :goto_0

    .line 174
    :cond_2
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mException:Ljava/lang/Exception;

    if-eqz v0, :cond_4

    .line 175
    invoke-virtual {p0, v0}, Lcom/synology/sylib/net/NetworkTask;->onPostFault(Ljava/lang/Exception;)V

    .line 176
    iget-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

    if-eqz p1, :cond_3

    .line 177
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mException:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;->onException(Ljava/lang/Exception;)V

    .line 179
    :cond_3
    iget-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mGenericExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

    if-eqz p1, :cond_5

    .line 180
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mException:Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;->onException(Ljava/lang/Exception;)V

    goto :goto_0

    .line 186
    :cond_4
    invoke-virtual {p0, p1}, Lcom/synology/sylib/net/NetworkTask;->onPostSuccess(Ljava/lang/Object;)V

    .line 187
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mCompleteListener:Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;

    if-eqz v0, :cond_5

    .line 188
    invoke-interface {v0, p1}, Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;->onComplete(Ljava/lang/Object;)V

    .line 192
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mFinishListener:Lcom/synology/sylib/net/NetworkTask$OnFinishListener;

    if-eqz p1, :cond_6

    .line 193
    invoke-interface {p1}, Lcom/synology/sylib/net/NetworkTask$OnFinishListener;->onFinish()V

    :cond_6
    :goto_1
    return-void
.end method

.method protected onPostFault(Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method protected onPostSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 115
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsCompleted:Z

    .line 117
    iput-boolean v0, p0, Lcom/synology/sylib/net/NetworkTask;->mIsAborted:Z

    .line 119
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mPreExecuteListener:Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;

    if-eqz v0, :cond_0

    .line 120
    invoke-interface {v0}, Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;->onPreExecute()V

    :cond_0
    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TProgress;)V"
        }
    .end annotation

    .line 147
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    .line 149
    iget-object v0, p0, Lcom/synology/sylib/net/NetworkTask;->mProgressUpdateListener:Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;

    if-eqz v0, :cond_0

    .line 150
    invoke-interface {v0, p1}, Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;->onProgressUpdate([Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public setOnCompleteListener(Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
            "TResult;>;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mCompleteListener:Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;

    return-void
.end method

.method public setOnExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

    return-void
.end method

.method public setOnFinishListener(Lcom/synology/sylib/net/NetworkTask$OnFinishListener;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mFinishListener:Lcom/synology/sylib/net/NetworkTask$OnFinishListener;

    return-void
.end method

.method public setOnGenericExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mGenericExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;

    return-void
.end method

.method public setOnIOExceptionListener(Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mIOExceptionListener:Lcom/synology/sylib/net/NetworkTask$OnIOExceptionListener;

    return-void
.end method

.method public setOnPreExecuteListener(Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mPreExecuteListener:Lcom/synology/sylib/net/NetworkTask$OnPreExecuteListener;

    return-void
.end method

.method public setOnProgressUpdateListener(Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener<",
            "TProgress;>;)V"
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lcom/synology/sylib/net/NetworkTask;->mProgressUpdateListener:Lcom/synology/sylib/net/NetworkTask$OnProgressUpdateListener;

    return-void
.end method
