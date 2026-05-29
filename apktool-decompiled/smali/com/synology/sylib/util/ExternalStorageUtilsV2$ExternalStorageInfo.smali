.class public Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;
.super Ljava/lang/Object;
.source "ExternalStorageUtilsV2.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/util/ExternalStorageUtilsV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExternalStorageInfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private mDisplayName:Ljava/lang/String;

.field private final mStoragePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mDisplayName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->isInternalStorage()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, -0x1

    return p1

    .line 41
    :cond_1
    invoke-virtual {p1}, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->isInternalStorage()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x1

    return p1

    .line 44
    :cond_2
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 24
    check-cast p1, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->compareTo(Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;)I

    move-result p1

    return p1
.end method

.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public getStoragePath()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    return-object v0
.end method

.method public isInternalStorage()Z
    .locals 2

    .line 51
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isSDcardStorage()Z
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->isInternalStorage()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public setDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtilsV2$ExternalStorageInfo;->mDisplayName:Ljava/lang/String;

    return-void
.end method
