.class public Lcom/synology/dsvideo/model/vo/SubErrorsVo;
.super Lcom/synology/dsvideo/model/vo/ErrorCodeVo;
.source "SubErrorsVo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;
    }
.end annotation


# instance fields
.field private errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/ErrorCodeVo;-><init>()V

    return-void
.end method


# virtual methods
.method public getSubCode()Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;
    .locals 2

    .line 9
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/SubErrorsVo;->errors:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 10
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/vo/SubErrorsVo$SubError;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
