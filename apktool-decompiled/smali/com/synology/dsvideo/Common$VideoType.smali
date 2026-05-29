.class public final enum Lcom/synology/dsvideo/Common$VideoType;
.super Ljava/lang/Enum;
.source "Common.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/Common;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/dsvideo/Common$VideoType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum COLLECTION:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum DOWNLOAD:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum FOLDER:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum HOME_VIDEO:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum MOVIE:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum SUBTITLE:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum TVSHOW:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum TVSHOW_EPISODE:Lcom/synology/dsvideo/Common$VideoType;

.field public static final enum TV_RECORD:Lcom/synology/dsvideo/Common$VideoType;


# direct methods
.method private static synthetic $values()[Lcom/synology/dsvideo/Common$VideoType;
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/synology/dsvideo/Common$VideoType;

    const/4 v1, 0x0

    .line 41
    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->MOVIE:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->TVSHOW:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->HOME_VIDEO:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->TV_RECORD:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->COLLECTION:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->TVSHOW_EPISODE:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->DOWNLOAD:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->SUBTITLE:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/synology/dsvideo/Common$VideoType;->FOLDER:Lcom/synology/dsvideo/Common$VideoType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 42
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "MOVIE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->MOVIE:Lcom/synology/dsvideo/Common$VideoType;

    .line 43
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "TVSHOW"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->TVSHOW:Lcom/synology/dsvideo/Common$VideoType;

    .line 44
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "HOME_VIDEO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->HOME_VIDEO:Lcom/synology/dsvideo/Common$VideoType;

    .line 45
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "TV_RECORD"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->TV_RECORD:Lcom/synology/dsvideo/Common$VideoType;

    .line 46
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "COLLECTION"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->COLLECTION:Lcom/synology/dsvideo/Common$VideoType;

    .line 47
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "TVSHOW_EPISODE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->TVSHOW_EPISODE:Lcom/synology/dsvideo/Common$VideoType;

    .line 48
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "DOWNLOAD"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->DOWNLOAD:Lcom/synology/dsvideo/Common$VideoType;

    .line 49
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "SUBTITLE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->SUBTITLE:Lcom/synology/dsvideo/Common$VideoType;

    .line 50
    new-instance v0, Lcom/synology/dsvideo/Common$VideoType;

    const-string v1, "FOLDER"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->FOLDER:Lcom/synology/dsvideo/Common$VideoType;

    .line 41
    invoke-static {}, Lcom/synology/dsvideo/Common$VideoType;->$values()[Lcom/synology/dsvideo/Common$VideoType;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Common$VideoType;->$VALUES:[Lcom/synology/dsvideo/Common$VideoType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/dsvideo/Common$VideoType;
    .locals 1

    .line 41
    const-class v0, Lcom/synology/dsvideo/Common$VideoType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/dsvideo/Common$VideoType;

    return-object p0
.end method

.method public static values()[Lcom/synology/dsvideo/Common$VideoType;
    .locals 1

    .line 41
    sget-object v0, Lcom/synology/dsvideo/Common$VideoType;->$VALUES:[Lcom/synology/dsvideo/Common$VideoType;

    invoke-virtual {v0}, [Lcom/synology/dsvideo/Common$VideoType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/dsvideo/Common$VideoType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/synology/dsvideo/Common$VideoType;->name()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
