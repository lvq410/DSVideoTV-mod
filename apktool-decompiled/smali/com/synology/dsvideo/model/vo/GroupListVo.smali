.class public Lcom/synology/dsvideo/model/vo/GroupListVo;
.super Ljava/lang/Object;
.source "GroupListVo.java"


# instance fields
.field channel:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/GroupVo;",
            ">;"
        }
    .end annotation
.end field

.field offset:I

.field program:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/GroupVo;",
            ">;"
        }
    .end annotation
.end field

.field total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getGroups()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/GroupVo;",
            ">;"
        }
    .end annotation

    .line 12
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/GroupListVo;->program:Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    .line 14
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/GroupListVo;->channel:Ljava/util/List;

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/synology/dsvideo/model/vo/GroupListVo;->offset:I

    return v0
.end method

.method public getTotal()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/synology/dsvideo/model/vo/GroupListVo;->total:I

    return v0
.end method
