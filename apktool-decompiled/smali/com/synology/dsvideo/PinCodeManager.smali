.class public Lcom/synology/dsvideo/PinCodeManager;
.super Ljava/lang/Object;
.source "PinCodeManager.java"


# static fields
.field private static sPinCode:Ljava/lang/String; = ""

.field private static sSkipOnce:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearPinCode()V
    .locals 1

    .line 19
    sget-boolean v0, Lcom/synology/dsvideo/PinCodeManager;->sSkipOnce:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 20
    sput-boolean v0, Lcom/synology/dsvideo/PinCodeManager;->sSkipOnce:Z

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 22
    invoke-static {v0}, Lcom/synology/dsvideo/PinCodeManager;->setPinCode(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static getPinCode()Ljava/lang/String;
    .locals 1

    .line 10
    sget-object v0, Lcom/synology/dsvideo/PinCodeManager;->sPinCode:Ljava/lang/String;

    return-object v0
.end method

.method public static hasPinCode()Z
    .locals 1

    .line 27
    sget-object v0, Lcom/synology/dsvideo/PinCodeManager;->sPinCode:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static setPinCode(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 14
    sput-boolean v0, Lcom/synology/dsvideo/PinCodeManager;->sSkipOnce:Z

    .line 15
    sput-object p0, Lcom/synology/dsvideo/PinCodeManager;->sPinCode:Ljava/lang/String;

    return-void
.end method

.method public static skipClearPinCodeOnce()V
    .locals 1

    const/4 v0, 0x1

    .line 31
    sput-boolean v0, Lcom/synology/dsvideo/PinCodeManager;->sSkipOnce:Z

    return-void
.end method
