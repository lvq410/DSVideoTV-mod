.class public abstract Lcom/synology/dsvideo/model/vo/AbsBaseVo;
.super Ljava/lang/Object;
.source "AbsBaseVo.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "E:",
        "Lcom/synology/dsvideo/model/vo/ErrorCodeVo;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private data:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private error:Lcom/synology/dsvideo/model/vo/ErrorCodeVo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private success:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 7
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/AbsBaseVo;->data:Ljava/lang/Object;

    return-object v0
.end method

.method public getError()Lcom/synology/dsvideo/model/vo/ErrorCodeVo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/AbsBaseVo;->error:Lcom/synology/dsvideo/model/vo/ErrorCodeVo;

    return-object v0
.end method

.method public getSuccess()Z
    .locals 1

    .line 13
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/AbsBaseVo;->success:Z

    return v0
.end method
