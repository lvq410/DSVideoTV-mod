.class public Lcom/synology/dsvideo/net/ErrorCode;
.super Ljava/lang/Object;
.source "ErrorCode.java"


# static fields
.field public static final ERROR_SSL:I = 0xa

.field public static final NEED_UPDATE_PACKAGE:I = 0x8

.field public static final NETWORK_ERROR:I = 0x3

.field public static final PACKAGE_NOT_FOUND:I = 0x5

.field public static final WEBAPI_AUTH_ERR_ACC_LOCKED:I = 0x19b

.field public static final WEBAPI_AUTH_ERR_MAX_TRIES:I = 0x197

.field public static final WEBAPI_AUTH_ERR_OTP_ENFORCED:I = 0x196

.field public static final WEBAPI_AUTH_ERR_OTP_INVALID:I = 0x194

.field public static final WEBAPI_AUTH_ERR_OTP_REQUIRE:I = 0x193

.field public static final WEBAPI_AUTH_ERR_PASSWORD_WRONG:I = 0x190

.field public static final WEBAPI_AUTH_ERR_PORTAL_PORT_INVALID:I = 0x195

.field public static final WEBAPI_AUTH_ERR_PRIVILEGE:I = 0x192

.field public static final WEBAPI_AUTH_ERR_PWD_EXPIRED:I = 0x199

.field public static final WEBAPI_AUTH_ERR_PWD_EXPIRED_CANT_CHANGE:I = 0x198

.field public static final WEBAPI_AUTH_ERR_PWD_MUST_CHANGE:I = 0x19a

.field public static final WEBAPI_ERR_NO_PERMISSION:I = 0x69

.field public static final WEBAPI_ERR_SESSION_TIMEOUT:I = 0x6a

.field public static final WEBAPI_ERR_SID_NOT_FOUND:I = 0x77

.field public static final WEBAPI_ERR_VTE_FORMAT_NOT_HARDWARE_SUPPORT:I = 0x1bd

.field public static final WEBAPI_ERR_VTE_FORMAT_NOT_SUPPORT:I = 0x1a5

.field public static final WEBAPI_ERR_VTE_NEED_CHANGE_MEM_LAYOUT:I = 0x1bc

.field public static final WEBAPI_ERR_VTE_OFFLINE_CONVERSION_BLOCK:I = 0x1c2

.field public static final WEBAPI_ERR_VTE_OFFLINE_CONVERSION_COMFIRM:I = 0x1c1

.field public static final WEBAPI_ERR_VTE_PARENTAL_PIN_INCORRECT:I = 0x579

.field public static final WEBAPI_ERR_VTE_PARENTAL_PIN_REQUIRED:I = 0x578

.field public static final WEBAPI_ERR_VTE_TRANS_ENABLE:I = 0x1a4

.field public static final WEBAPI_ERR_VTE_VIDEO_OUT_OF_FRAMERATE_CAPABILITY:I = 0x1bf

.field public static final WEBAPI_ERR_VTE_VIDEO_OUT_OF_PROFILE_CAPABILITY:I = 0x1c0

.field public static final WEBAPI_ERR_VTE_VIDEO_OUT_OF_RESOLUTION_CAPABILITY:I = 0x1be

.field public static final WEBAPI_SUBERR_TRANS_AUDIO_NOT_SUPPORTED:I = 0x1b7


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getErrStrWithCode(I)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    .line 45
    invoke-static {p0, v0}, Lcom/synology/dsvideo/net/ErrorCode;->getErrStrWithCode(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getErrStrWithCode(ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 50
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_a

    const/4 v1, 0x5

    if-eq p0, v1, :cond_9

    const/16 v1, 0x8

    if-eq p0, v1, :cond_8

    const/16 v1, 0xa

    if-eq p0, v1, :cond_7

    const/16 v1, 0x77

    if-eq p0, v1, :cond_6

    const/16 v1, 0x190

    if-eq p0, v1, :cond_5

    const/16 v1, 0x1b7

    const-string v2, "%@"

    if-eq p0, v1, :cond_4

    const/16 v1, 0x69

    if-eq p0, v1, :cond_6

    const/16 v1, 0x6a

    if-eq p0, v1, :cond_6

    const/16 v1, 0x1a4

    if-eq p0, v1, :cond_3

    const/16 v1, 0x1a5

    if-eq p0, v1, :cond_2

    const/16 p1, 0x578

    if-eq p0, p1, :cond_1

    const/16 p1, 0x579

    if-eq p0, p1, :cond_0

    const p1, 0x7f100075

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    const p0, 0x7f10007f

    .line 141
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_0
    const p0, 0x7f10006b

    .line 129
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_1
    const p0, 0x7f10006c

    .line 126
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_2
    const p0, 0x7f100071

    .line 123
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_3
    const p0, 0x7f100070

    .line 120
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_4
    const p0, 0x7f100072

    .line 117
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_5
    const p0, 0x7f100083

    .line 114
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_6
    const p0, 0x7f100065

    .line 111
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_7
    const p0, 0x7f100054

    .line 84
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_8
    const p0, 0x7f100076

    .line 81
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 78
    :pswitch_9
    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    .line 75
    :pswitch_a
    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_b
    const p0, 0x7f100064

    .line 71
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_c
    const p0, 0x7f10006e

    .line 68
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_d
    const p0, 0x7f100055

    .line 59
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_e
    const p0, 0x7f10006f

    .line 65
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_f
    const p0, 0x7f10003d

    .line 62
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_0

    :pswitch_10
    const p0, 0x7f100069

    .line 56
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const p0, 0x7f10010a

    .line 138
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const p0, 0x7f10010b

    .line 135
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const p0, 0x7f100082

    .line 105
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_3
    const p0, 0x7f100061

    .line 102
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_4
    const p0, 0x7f100081

    .line 108
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_5
    const p0, 0x7f1000e5

    .line 87
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_6
    const p0, 0x7f100079

    .line 99
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_7
    const p0, 0x7f10007a

    .line 132
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_8
    const p0, 0x7f100066

    .line 94
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_9
    const p0, 0x7f100073

    .line 90
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "[__PACKAGE_NAME__]"

    const-string v0, "Video Station"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_a
    const p0, 0x7f100067

    .line 53
    invoke-virtual {v0, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x192
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1bc
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
