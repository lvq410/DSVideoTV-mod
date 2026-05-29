.class public Lcom/synology/dsvideo/model/DrawerItem$Builder;
.super Ljava/lang/Object;
.source "DrawerItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/model/DrawerItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field iconRes:I

.field library:Lcom/synology/dsvideo/model/vo/Library;

.field title:Ljava/lang/String;

.field type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 41
    iput v0, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type:I

    .line 47
    iput-object p1, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->title:Ljava/lang/String;

    return-void
.end method

.method private applyValues(Lcom/synology/dsvideo/model/DrawerItem;)V
    .locals 1

    .line 72
    iget v0, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type:I

    iput v0, p1, Lcom/synology/dsvideo/model/DrawerItem;->type:I

    .line 73
    iget v0, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->iconRes:I

    iput v0, p1, Lcom/synology/dsvideo/model/DrawerItem;->iconRes:I

    .line 74
    iget-object v0, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->title:Ljava/lang/String;

    iput-object v0, p1, Lcom/synology/dsvideo/model/DrawerItem;->title:Ljava/lang/String;

    .line 75
    iget-object v0, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library:Lcom/synology/dsvideo/model/vo/Library;

    iput-object v0, p1, Lcom/synology/dsvideo/model/DrawerItem;->library:Lcom/synology/dsvideo/model/vo/Library;

    return-void
.end method


# virtual methods
.method public build()Lcom/synology/dsvideo/model/DrawerItem;
    .locals 2

    .line 66
    new-instance v0, Lcom/synology/dsvideo/model/DrawerItem;

    iget-object v1, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->title:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/synology/dsvideo/model/DrawerItem;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-direct {p0, v0}, Lcom/synology/dsvideo/model/DrawerItem$Builder;->applyValues(Lcom/synology/dsvideo/model/DrawerItem;)V

    return-object v0
.end method

.method public icon(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;
    .locals 0

    .line 56
    iput p1, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->iconRes:I

    return-object p0
.end method

.method public library(Lcom/synology/dsvideo/model/vo/Library;)Lcom/synology/dsvideo/model/DrawerItem$Builder;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->library:Lcom/synology/dsvideo/model/vo/Library;

    return-object p0
.end method

.method public type(I)Lcom/synology/dsvideo/model/DrawerItem$Builder;
    .locals 0

    .line 51
    iput p1, p0, Lcom/synology/dsvideo/model/DrawerItem$Builder;->type:I

    return-object p0
.end method
