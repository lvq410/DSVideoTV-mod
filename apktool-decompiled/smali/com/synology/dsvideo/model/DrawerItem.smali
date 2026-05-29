.class public Lcom/synology/dsvideo/model/DrawerItem;
.super Landroid/support/v17/leanback/widget/HeaderItem;
.source "DrawerItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/model/DrawerItem$Builder;
    }
.end annotation


# static fields
.field public static final TYPE_COLLECTION:I = 0x4

.field public static final TYPE_HEADER:I = 0x0

.field public static final TYPE_HOME_PAGE:I = 0x3

.field public static final TYPE_LIBRARY:I = 0x2

.field public static final TYPE_SETTING:I = 0x1


# instance fields
.field iconRes:I

.field library:Lcom/synology/dsvideo/model/vo/Library;

.field title:Ljava/lang/String;

.field type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/support/v17/leanback/widget/HeaderItem;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getIconRes()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/synology/dsvideo/model/DrawerItem;->iconRes:I

    return v0
.end method

.method public getLibrary()Lcom/synology/dsvideo/model/vo/Library;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/synology/dsvideo/model/DrawerItem;->library:Lcom/synology/dsvideo/model/vo/Library;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/synology/dsvideo/model/DrawerItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/synology/dsvideo/model/DrawerItem;->type:I

    return v0
.end method
