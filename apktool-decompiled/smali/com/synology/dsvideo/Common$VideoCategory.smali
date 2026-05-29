.class public final enum Lcom/synology/dsvideo/Common$VideoCategory;
.super Ljava/lang/Enum;
.source "Common.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/Common;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "VideoCategory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/dsvideo/Common$VideoCategory;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum ACTOR:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum ALL:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum CERTIFICATE:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum CHANNELNAME:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum CONTAINER:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum DATE:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum DIRECTOR:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum DUATION:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum FILE_COUNT:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum FOLDER:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum GENRE:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum RATING:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum RECENTLY_ADDED:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum RECENTLY_RELEASE:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum RECENTLY_WATCHED:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum RESOLUTION:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum TITLE:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum WATCH_STATUS:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum WRITER:Lcom/synology/dsvideo/Common$VideoCategory;

.field public static final enum YEAR:Lcom/synology/dsvideo/Common$VideoCategory;


# direct methods
.method private static synthetic $values()[Lcom/synology/dsvideo/Common$VideoCategory;
    .locals 3

    const/16 v0, 0x14

    new-array v0, v0, [Lcom/synology/dsvideo/Common$VideoCategory;

    const/4 v1, 0x0

    .line 18
    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->ALL:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_ADDED:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_WATCHED:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_RELEASE:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->YEAR:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->DIRECTOR:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->WRITER:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->ACTOR:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->GENRE:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->CERTIFICATE:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->FOLDER:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->DATE:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->CHANNELNAME:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->TITLE:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->RESOLUTION:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->WATCH_STATUS:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->FILE_COUNT:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->CONTAINER:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->DUATION:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/synology/dsvideo/Common$VideoCategory;->RATING:Lcom/synology/dsvideo/Common$VideoCategory;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 19
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "ALL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->ALL:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 20
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "RECENTLY_ADDED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_ADDED:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 21
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "RECENTLY_WATCHED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_WATCHED:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 22
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "RECENTLY_RELEASE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RECENTLY_RELEASE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 23
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "YEAR"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->YEAR:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 24
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "DIRECTOR"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->DIRECTOR:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 25
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "WRITER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->WRITER:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 26
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "ACTOR"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->ACTOR:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 27
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "GENRE"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->GENRE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 28
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "CERTIFICATE"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->CERTIFICATE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 29
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "FOLDER"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->FOLDER:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 30
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "DATE"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->DATE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 31
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "CHANNELNAME"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->CHANNELNAME:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 32
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "TITLE"

    const/16 v2, 0xd

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->TITLE:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 33
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "RESOLUTION"

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RESOLUTION:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 34
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "WATCH_STATUS"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->WATCH_STATUS:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 35
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "FILE_COUNT"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->FILE_COUNT:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 36
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "CONTAINER"

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->CONTAINER:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 37
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "DUATION"

    const/16 v2, 0x12

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->DUATION:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 38
    new-instance v0, Lcom/synology/dsvideo/Common$VideoCategory;

    const-string v1, "RATING"

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Lcom/synology/dsvideo/Common$VideoCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->RATING:Lcom/synology/dsvideo/Common$VideoCategory;

    .line 18
    invoke-static {}, Lcom/synology/dsvideo/Common$VideoCategory;->$values()[Lcom/synology/dsvideo/Common$VideoCategory;

    move-result-object v0

    sput-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->$VALUES:[Lcom/synology/dsvideo/Common$VideoCategory;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/dsvideo/Common$VideoCategory;
    .locals 1

    .line 18
    const-class v0, Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/dsvideo/Common$VideoCategory;

    return-object p0
.end method

.method public static values()[Lcom/synology/dsvideo/Common$VideoCategory;
    .locals 1

    .line 18
    sget-object v0, Lcom/synology/dsvideo/Common$VideoCategory;->$VALUES:[Lcom/synology/dsvideo/Common$VideoCategory;

    invoke-virtual {v0}, [Lcom/synology/dsvideo/Common$VideoCategory;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/dsvideo/Common$VideoCategory;

    return-object v0
.end method
