.class public Lcom/synology/dsvideo/model/GroupItem;
.super Ljava/lang/Object;
.source "GroupItem.java"


# instance fields
.field private groupType:Ljava/lang/String;

.field private previewUrls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFromGroupVo(Lcom/synology/dsvideo/model/vo/GroupVo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/GroupItem;
    .locals 2

    .line 13
    new-instance v0, Lcom/synology/dsvideo/model/GroupItem;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/GroupItem;-><init>()V

    .line 14
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/GroupVo;->getTitle()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/model/GroupItem;->title:Ljava/lang/String;

    .line 15
    iput-object p1, v0, Lcom/synology/dsvideo/model/GroupItem;->groupType:Ljava/lang/String;

    .line 16
    invoke-virtual {p0, p2}, Lcom/synology/dsvideo/model/vo/GroupVo;->getPreviewUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v0, Lcom/synology/dsvideo/model/GroupItem;->previewUrls:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public getGroupType()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/synology/dsvideo/model/GroupItem;->groupType:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviewUrls()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/synology/dsvideo/model/GroupItem;->previewUrls:Ljava/util/List;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/synology/dsvideo/model/GroupItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/synology/dsvideo/model/GroupItem;->title:Ljava/lang/String;

    return-void
.end method
