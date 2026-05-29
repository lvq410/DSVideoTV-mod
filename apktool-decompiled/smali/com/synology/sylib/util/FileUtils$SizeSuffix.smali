.class final enum Lcom/synology/sylib/util/FileUtils$SizeSuffix;
.super Ljava/lang/Enum;
.source "FileUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/util/FileUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "SizeSuffix"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/sylib/util/FileUtils$SizeSuffix;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum B:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum EB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum GB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum KB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum MB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum PB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum TB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum YB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

.field public static final enum ZB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 45
    new-instance v0, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v1, "B"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->B:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v1, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v3, "KB"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->KB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v3, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v5, "MB"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->MB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v5, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v7, "GB"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->GB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v7, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v9, "TB"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->TB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v9, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v11, "PB"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->PB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v11, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v13, "EB"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->EB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v13, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v15, "ZB"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->ZB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    new-instance v15, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const-string v14, "YB"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/synology/sylib/util/FileUtils$SizeSuffix;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->YB:Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    const/16 v14, 0x9

    new-array v14, v14, [Lcom/synology/sylib/util/FileUtils$SizeSuffix;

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

    .line 44
    sput-object v14, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->$VALUES:[Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/sylib/util/FileUtils$SizeSuffix;
    .locals 1

    .line 44
    const-class v0, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    return-object p0
.end method

.method public static values()[Lcom/synology/sylib/util/FileUtils$SizeSuffix;
    .locals 1

    .line 44
    sget-object v0, Lcom/synology/sylib/util/FileUtils$SizeSuffix;->$VALUES:[Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    invoke-virtual {v0}, [Lcom/synology/sylib/util/FileUtils$SizeSuffix;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/sylib/util/FileUtils$SizeSuffix;

    return-object v0
.end method
