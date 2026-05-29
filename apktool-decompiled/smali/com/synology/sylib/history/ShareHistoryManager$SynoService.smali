.class public final enum Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
.super Ljava/lang/Enum;
.source "ShareHistoryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ShareHistoryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SynoService"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/sylib/history/ShareHistoryManager$SynoService;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum AUDIO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum CAM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum DOWNLOAD:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum FILE:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum NOTE:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum PHOTO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum VIDEO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field public static final enum WEBDAV:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 37
    new-instance v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v1, "DSM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 38
    new-instance v1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v3, "WEBDAV"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->WEBDAV:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 39
    new-instance v3, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v5, "PHOTO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->PHOTO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 40
    new-instance v5, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v7, "FILE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->FILE:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 41
    new-instance v7, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v9, "AUDIO"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->AUDIO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 42
    new-instance v9, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v11, "DOWNLOAD"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DOWNLOAD:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 43
    new-instance v11, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v13, "CAM"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->CAM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 44
    new-instance v13, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v15, "VIDEO"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->VIDEO:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    .line 45
    new-instance v15, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v14, "NOTE"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->NOTE:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const/16 v14, 0x9

    new-array v14, v14, [Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    aput-object v0, v14, v2

    aput-object v1, v14, v4

    aput-object v3, v14, v6

    aput-object v5, v14, v8

    aput-object v7, v14, v10

    const/4 v0, 0x5

    aput-object v9, v14, v0

    const/4 v0, 0x6

    aput-object v11, v14, v0

    const/4 v0, 0x7

    aput-object v13, v14, v0

    aput-object v15, v14, v12

    .line 36
    sput-object v14, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->$VALUES:[Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
    .locals 1

    .line 36
    const-class v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object p0
.end method

.method public static values()[Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
    .locals 1

    .line 36
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->$VALUES:[Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    invoke-virtual {v0}, [Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object v0
.end method


# virtual methods
.method public getDefaultHttpPort()I
    .locals 2

    .line 48
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager$1;->$SwitchMap$com$synology$sylib$history$ShareHistoryManager$SynoService:[I

    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/16 v0, 0x1388

    return v0

    :cond_0
    const/16 v0, 0x50

    return v0

    :cond_1
    const/16 v0, 0x138d

    return v0
.end method

.method public getDefaultHttpsPort()I
    .locals 2

    .line 62
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager$1;->$SwitchMap$com$synology$sylib$history$ShareHistoryManager$SynoService:[I

    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/16 v0, 0x1389

    return v0

    :cond_0
    const/16 v0, 0x1bb

    return v0

    :cond_1
    const/16 v0, 0x138e

    return v0
.end method
