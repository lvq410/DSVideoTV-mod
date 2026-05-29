.class public Lcom/synology/dsvideo/model/ErrorCodeConvertor;
.super Ljava/lang/Object;
.source "ErrorCodeConvertor.java"


# static fields
.field public static final kVTEAudioNotSupport:I = 0x4b4

.field public static final kVTECloseFault:I = 0x4bd

.field public static final kVTEFormatNotSupport:I = 0x4bb

.field public static final kVTEOpenFault:I = 0x4bc

.field public static final kVTESpaceNotEnough:I = 0x4b3

.field public static final kVTETransEnable:I = 0x4b0

.field public static final kVTETransFaultOfflineConvesingBlock:I = 0x4b2

.field public static final kVTETransFaultOfflineConvesingConfirm:I = 0x4b1

.field public static final kVTETransHardwareNotSupport:I = 0x4b7

.field public static final kVTETransNeedChangeMemLayout:I = 0x4b6

.field public static final kVTETransOutOfFramerateCapability:I = 0x4b9

.field public static final kVTETransOutOfProfileCapability:I = 0x4ba

.field public static final kVTETransOutOfResolutionCapability:I = 0x4b8

.field public static final kVTEVideoNotSupport:I = 0x4b5


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getErrorCode(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    return p0

    :pswitch_1
    const/16 p0, 0x1c0

    return p0

    :pswitch_2
    const/16 p0, 0x1bf

    return p0

    :pswitch_3
    const/16 p0, 0x1be

    return p0

    :pswitch_4
    const/16 p0, 0x1bd

    return p0

    :pswitch_5
    const/16 p0, 0x1bc

    return p0

    :pswitch_6
    const/16 p0, 0x1a5

    return p0

    :pswitch_7
    const/16 p0, 0x1b7

    return p0

    :pswitch_8
    const/16 p0, 0x1c2

    return p0

    :pswitch_9
    const/16 p0, 0x1c1

    return p0

    :pswitch_a
    const/16 p0, 0x1a4

    return p0

    :pswitch_data_0
    .packed-switch 0x4b0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_6
    .end packed-switch
.end method
