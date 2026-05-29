.class public Lcom/synology/dsvideo/model/GeneralItems;
.super Ljava/lang/Object;
.source "GeneralItems.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field protected offset:I

.field protected total:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/GeneralItems;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addItem(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lcom/synology/dsvideo/model/GeneralItems;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/synology/dsvideo/model/GeneralItems;->items:Ljava/util/List;

    return-object v0
.end method

.method public getOffset()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/synology/dsvideo/model/GeneralItems;->offset:I

    return v0
.end method

.method public getTotal()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/synology/dsvideo/model/GeneralItems;->total:I

    return v0
.end method

.method public setOffset(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/synology/dsvideo/model/GeneralItems;->offset:I

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 40
    iput p1, p0, Lcom/synology/dsvideo/model/GeneralItems;->total:I

    return-void
.end method
