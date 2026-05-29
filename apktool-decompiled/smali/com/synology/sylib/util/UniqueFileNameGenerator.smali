.class public Lcom/synology/sylib/util/UniqueFileNameGenerator;
.super Ljava/lang/Object;
.source "UniqueFileNameGenerator.java"


# static fields
.field private static final DEFAULT_FILE_PATTERN:Ljava/lang/String; = "%s-%d"


# instance fields
.field private final mExtName:Ljava/lang/String;

.field private mIndex:I

.field private final mMainName:Ljava/lang/String;

.field private mPattern:Ljava/lang/String;

.field private final mTargetFileName:Ljava/lang/String;

.field private final mTargetFolder:Ljava/io/File;

.field private final mWithDot:Z


# direct methods
.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    const-string v0, "%s-%d"

    .line 19
    invoke-direct {p0, p1, p2, v0}, Lcom/synology/sylib/util/UniqueFileNameGenerator;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mIndex:I

    .line 23
    iput-object p3, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mPattern:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFolder:Ljava/io/File;

    .line 25
    iput-object p2, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFileName:Ljava/lang/String;

    const-string p1, "."

    .line 26
    invoke-virtual {p2, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    const/4 p3, 0x1

    if-ltz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 27
    :goto_0
    iput-boolean v1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mWithDot:Z

    if-eqz v1, :cond_1

    .line 29
    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mMainName:Ljava/lang/String;

    add-int/2addr p1, p3

    .line 30
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mExtName:Ljava/lang/String;

    goto :goto_1

    .line 32
    :cond_1
    iput-object p2, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mMainName:Ljava/lang/String;

    const-string p1, ""

    .line 33
    iput-object p1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mExtName:Ljava/lang/String;

    :goto_1
    return-void
.end method


# virtual methods
.method public final determineUniqueFile()Ljava/io/File;
    .locals 3

    .line 38
    invoke-virtual {p0}, Lcom/synology/sylib/util/UniqueFileNameGenerator;->getName()Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFolder:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    invoke-virtual {p0}, Lcom/synology/sylib/util/UniqueFileNameGenerator;->next()V

    .line 42
    invoke-virtual {p0}, Lcom/synology/sylib/util/UniqueFileNameGenerator;->getName()Ljava/lang/String;

    move-result-object v0

    .line 43
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFolder:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final getName()Ljava/lang/String;
    .locals 6

    .line 49
    iget v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mIndex:I

    if-nez v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFileName:Ljava/lang/String;

    return-object v0

    .line 52
    :cond_0
    iget-boolean v1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mWithDot:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz v1, :cond_1

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mPattern:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mMainName:Ljava/lang/String;

    aput-object v5, v4, v3

    iget v3, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mExtName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 55
    :cond_1
    iget-object v1, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mPattern:Ljava/lang/String;

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mTargetFileName:Ljava/lang/String;

    aput-object v5, v4, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v2

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final next()V
    .locals 1

    .line 61
    iget v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/synology/sylib/util/UniqueFileNameGenerator;->mIndex:I

    return-void
.end method
