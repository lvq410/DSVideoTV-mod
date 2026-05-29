.class public Lcom/synology/dsvideo/model/vo/Library;
.super Ljava/lang/Object;
.source "Library.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private filterData:Lcom/synology/dsvideo/model/FilterData;

.field private id:Ljava/lang/String;

.field private isPublic:Z

.field private title:Ljava/lang/String;

.field private type:Ljava/lang/String;

.field private visible:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/Library;->isPublic:Z

    .line 17
    iput-boolean v0, p0, Lcom/synology/dsvideo/model/vo/Library;->visible:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    .line 21
    invoke-direct {p0, p1, v0}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    .line 25
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/dsvideo/model/vo/Library;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/Library;-><init>()V

    .line 30
    iput-object p3, p0, Lcom/synology/dsvideo/model/vo/Library;->title:Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Library;->id:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/synology/dsvideo/model/vo/Library;->type:Ljava/lang/String;

    .line 33
    invoke-virtual {p0}, Lcom/synology/dsvideo/model/vo/Library;->initFilterData()V

    return-void
.end method


# virtual methods
.method public getFilterData()Lcom/synology/dsvideo/model/FilterData;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->filterData:Lcom/synology/dsvideo/model/FilterData;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getUniqueKey()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Library;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/dsvideo/model/vo/Library;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVideoType()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->type:Ljava/lang/String;

    return-object v0
.end method

.method public initFilterData()V
    .locals 1

    .line 37
    new-instance v0, Lcom/synology/dsvideo/model/FilterData;

    invoke-direct {v0}, Lcom/synology/dsvideo/model/FilterData;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->filterData:Lcom/synology/dsvideo/model/FilterData;

    return-void
.end method

.method public isPublic()Z
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/Library;->isPublic:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 90
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/Library;->visible:Z

    return v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Library;->id:Ljava/lang/String;

    return-void
.end method

.method public setIsPublic(Z)V
    .locals 0

    .line 54
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/vo/Library;->isPublic:Z

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Library;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/Library;->type:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/Library;->title:Ljava/lang/String;

    return-object v0
.end method
