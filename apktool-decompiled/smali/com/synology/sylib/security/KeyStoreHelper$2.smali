.class synthetic Lcom/synology/sylib/security/KeyStoreHelper$2;
.super Ljava/lang/Object;
.source "KeyStoreHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/security/KeyStoreHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$synology$sylib$security$KeyStoreHelper$Method:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 550
    invoke-static {}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->values()[Lcom/synology/sylib/security/KeyStoreHelper$Method;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/synology/sylib/security/KeyStoreHelper$2;->$SwitchMap$com$synology$sylib$security$KeyStoreHelper$Method:[I

    :try_start_0
    sget-object v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;->RSA_HYBRID:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-virtual {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/synology/sylib/security/KeyStoreHelper$2;->$SwitchMap$com$synology$sylib$security$KeyStoreHelper$Method:[I

    sget-object v1, Lcom/synology/sylib/security/KeyStoreHelper$Method;->AES_KEYSTORE:Lcom/synology/sylib/security/KeyStoreHelper$Method;

    invoke-virtual {v1}, Lcom/synology/sylib/security/KeyStoreHelper$Method;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
