.class public final enum Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;
.super Ljava/lang/Enum;
.source "ProfileActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ui/ProfileActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ProfileType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

.field public static final enum PROFILE_DS_IN_LAN:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

.field public static final enum PROFILE_HEADER:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

.field public static final enum PROFILE_HISTORY:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 49
    new-instance v0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    const-string v1, "PROFILE_HEADER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HEADER:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    .line 50
    new-instance v1, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    const-string v3, "PROFILE_HISTORY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HISTORY:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    .line 51
    new-instance v3, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    const-string v5, "PROFILE_DS_IN_LAN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_DS_IN_LAN:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 48
    sput-object v5, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->$VALUES:[Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 56
    iput p3, p0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;
    .locals 1

    .line 48
    const-class v0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    return-object p0
.end method

.method public static values()[Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;
    .locals 1

    .line 48
    sget-object v0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->$VALUES:[Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    invoke-virtual {v0}, [Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->value:I

    return v0
.end method
