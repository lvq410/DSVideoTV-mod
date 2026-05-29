.class public Lcom/synology/dsvideo/model/vo/LibraryListVo;
.super Ljava/lang/Object;
.source "LibraryListVo.java"


# instance fields
.field private libraries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;"
        }
    .end annotation
.end field

.field private offset:I

.field private total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLibraries()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/vo/Library;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/LibraryListVo;->libraries:Ljava/util/List;

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/synology/dsvideo/model/vo/LibraryListVo;->offset:I

    return v0
.end method

.method public getTotal()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/synology/dsvideo/model/vo/LibraryListVo;->total:I

    return v0
.end method

.method public setOffset(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/synology/dsvideo/model/vo/LibraryListVo;->offset:I

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 16
    iput p1, p0, Lcom/synology/dsvideo/model/vo/LibraryListVo;->total:I

    return-void
.end method
