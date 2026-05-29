.class final enum Lcom/synology/sylib/security/KeyStoreHelper$Method;
.super Ljava/lang/Enum;
.source "KeyStoreHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/security/KeyStoreHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Method"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/synology/sylib/security/KeyStoreHelper$Method;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/synology/sylib/security/KeyStoreHelper$Method;

.field public static final enum AES_KEYSTORE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

.field public static final enum NOT_SPECIFIC:Lcom/synology/sylib/security/KeyStoreHelper$Method;

.field public static final enum RSA_HYBRID:Lcom/synology/sylib/security/KeyStoreHelper$Method;

.field public static final enum SIMPLE_ENCODE:Lcom/synology/sylib/security/KeyStoreHelper$Method;


# instance fields
.field private final isHybrid:Z

.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 145
    new-instance v0, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const/4 v1, -0x1

    const-string v2, "NOT_SPECIFIC"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1, v3}, Lcom/synology/sylib/security/KeyStoreHelper$Method;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->NOT_SPECIFIC:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    .line 146
    new-instance v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const-string v2, "SIMPLE_ENCODE"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3, v3}, Lcom/synology/sylib/security/KeyStoreHelper$Method;-><init>(Ljava/lang/String;IIZ)V

    sput-object v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;->SIMPLE_ENCODE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    .line 147
    new-instance v2, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const-string v5, "RSA_HYBRID"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4, v4}, Lcom/synology/sylib/security/KeyStoreHelper$Method;-><init>(Ljava/lang/String;IIZ)V

    sput-object v2, Lcom/synology/sylib/security/KeyStoreHelper$Method;->RSA_HYBRID:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    .line 148
    new-instance v5, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const-string v7, "AES_KEYSTORE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v6, v3}, Lcom/synology/sylib/security/KeyStoreHelper$Method;-><init>(Ljava/lang/String;IIZ)V

    sput-object v5, Lcom/synology/sylib/security/KeyStoreHelper$Method;->AES_KEYSTORE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/synology/sylib/security/KeyStoreHelper$Method;

    aput-object v0, v7, v3

    aput-object v1, v7, v4

    aput-object v2, v7, v6

    aput-object v5, v7, v8

    .line 144
    sput-object v7, Lcom/synology/sylib/security/KeyStoreHelper$Method;->$VALUES:[Lcom/synology/sylib/security/KeyStoreHelper$Method;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)V"
        }
    .end annotation

    .line 153
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 154
    iput p3, p0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->value:I

    .line 155
    iput-boolean p4, p0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->isHybrid:Z

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/security/KeyStoreHelper$Method;)I
    .locals 0

    .line 144
    iget p0, p0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->value:I

    return p0
.end method

.method public static get(I)Lcom/synology/sylib/security/KeyStoreHelper$Method;
    .locals 5

    .line 159
    invoke-static {}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->values()[Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 160
    iget v4, v3, Lcom/synology/sylib/security/KeyStoreHelper$Method;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 164
    :cond_1
    sget-object p0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->NOT_SPECIFIC:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/synology/sylib/security/KeyStoreHelper$Method;
    .locals 1

    .line 144
    const-class v0, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/security/KeyStoreHelper$Method;

    return-object p0
.end method

.method public static values()[Lcom/synology/sylib/security/KeyStoreHelper$Method;
    .locals 1

    .line 144
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper$Method;->$VALUES:[Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-virtual {v0}, [Lcom/synology/sylib/security/KeyStoreHelper$Method;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/sylib/security/KeyStoreHelper$Method;

    return-object v0
.end method
