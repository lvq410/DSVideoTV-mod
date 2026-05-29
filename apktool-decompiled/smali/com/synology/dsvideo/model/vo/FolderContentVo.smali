.class public Lcom/synology/dsvideo/model/vo/FolderContentVo;
.super Ljava/lang/Object;
.source "FolderContentVo.java"


# instance fields
.field objects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/FolderContent;",
            ">;"
        }
    .end annotation
.end field

.field offset:I

.field total:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->objects:Ljava/util/List;

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->offset:I

    .line 15
    iput v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->total:I

    return-void
.end method


# virtual methods
.method public getFolderContents()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/FolderContent;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->objects:Ljava/util/List;

    if-nez v0, :cond_0

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->objects:Ljava/util/List;

    .line 22
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->objects:Ljava/util/List;

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->offset:I

    return v0
.end method

.method public getTotal()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/synology/dsvideo/model/vo/FolderContentVo;->total:I

    return v0
.end method
