.class public Lcom/synology/dsvideo/model/vo/MetadataV2Vo;
.super Ljava/lang/Object;
.source "MetadataV2Vo.java"


# instance fields
.field private metadatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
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
.method public getMetadatas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 9
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/MetadataV2Vo;->metadatas:Ljava/util/List;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/synology/dsvideo/model/vo/MetadataV2Vo;->total:I

    return v0
.end method
