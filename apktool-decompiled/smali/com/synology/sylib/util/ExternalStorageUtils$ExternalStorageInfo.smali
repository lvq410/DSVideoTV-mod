.class public Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;
.super Ljava/lang/Object;
.source "ExternalStorageUtils.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/util/ExternalStorageUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExternalStorageInfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private final mPackagePath:Ljava/lang/String;

.field private final mStoragePath:Ljava/lang/String;

.field private final mWritable:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 37
    invoke-direct {p0, v0}, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->canCreateFile(Ljava/io/File;)Z

    move-result v0

    .line 39
    iput-object p2, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    .line 40
    iput-boolean v0, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mWritable:Z

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "/Android/data/%s/files/"

    .line 41
    invoke-static {p2, p1, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mPackagePath:Ljava/lang/String;

    return-void
.end method

.method private canCreateFile(Ljava/io/File;)Z
    .locals 2

    :try_start_0
    const-string v0, ".test-create-file."

    const-string v1, ".tmp"

    .line 65
    invoke-static {v0, v1, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 66
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public compareTo(Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;)I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mPackagePath:Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->compareTo(Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;)I

    move-result p1

    return p1
.end method

.method public getPackagePath()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mPackagePath:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mStoragePath:Ljava/lang/String;

    return-object v0
.end method

.method public isRestricted()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/synology/sylib/util/ExternalStorageUtils$ExternalStorageInfo;->mWritable:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
