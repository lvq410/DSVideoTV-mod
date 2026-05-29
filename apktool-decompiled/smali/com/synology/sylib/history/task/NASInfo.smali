.class public Lcom/synology/sylib/history/task/NASInfo;
.super Ljava/lang/Object;
.source "NASInfo.java"


# static fields
.field public static final FHOSTQC_BOOTING:I = 0x5

.field public static final FHOSTQC_DONE:I = 0x1

.field public static final FHOSTQC_FALSE:I = 0x0

.field public static final FHOSTQC_INSTALLING_QCONFIGING:I = 0xd

.field public static final FHOSTQC_MEM_TESTING:I = 0x9

.field public static final FHOSTQC_NETSET:I = 0x8

.field public static final FHOSTQC_NET_TESTING:I = 0xa

.field public static final FHOSTQC_NOTINSTALL:I = 0x2

.field public static final FHOSTQC_NUM:I = 0xf

.field public static final FHOSTQC_OFF_LINE:I = 0xc

.field public static final FHOSTQC_QUOTA_CHECKING:I = 0x6

.field public static final FHOSTQC_SERVICE_STARTING:I = 0x7

.field public static final FHOSTQC_SYS_CRASH:I = 0x4

.field public static final FHOSTQC_SYS_MIGRAT:I = 0xe

.field public static final FHOSTQC_SYS_RECOVERABLE:I = 0xb

.field public static final FHOSTQC_UPDATING:I = 0x3

.field public static final FHOST_DATATIME_LEN:I = 0x13

.field public static final FHOST_DEVICE_NAME_LEN:I = 0x10

.field public static final FHOST_DOMAIN_LEN:I = 0x100

.field public static final FHOST_DSM_MODEL_LEN:I = 0x2f

.field public static final FHOST_DSM_VERSION_LEN:I = 0x7

.field public static final FHOST_FILER_STATUS_LEN:I = 0x40

.field public static final FHOST_LANGDISP_LEN:I = 0x20

.field public static final FHOST_LANGMAIL_LEN:I = 0x20

.field public static final FHOST_MAILADDR_LEN:I = 0x80

.field public static final FHOST_MAX_OS_NAME_LEN:I = 0x8

.field public static final FHOST_MAX_SERIAL_LEN:I = 0x20

.field public static final FHOST_MODEL_NAME_LEN:I = 0x100

.field public static final FHOST_NASNAME_LEN:I = 0x20

.field public static final FHOST_NTP_PERIOD_LEN:I = 0x9

.field public static final FHOST_PASSWD_LEN_OLD:I = 0xc

.field public static final FHOST_PASSWD_MATRIX_MAX:I = 0x600

.field public static final FHOST_PASSWD_UTF32_MAX:I = 0x7f

.field public static final FHOST_PASSWD_UTF8_MAX:I = 0x2fa

.field public static final FHOST_PASSWORD_LEN:I = 0x600

.field public static final FHOST_PKT_MAX_OUTPUT_LEN:I = 0x2000

.field public static final FHOST_PORT_RECV:I = 0x270f

.field public static final FHOST_PORT_SEND:I = 0x4d2

.field public static final FHOST_SERIAL_LEN:I = 0xb

.field public static final FHOST_STATUS_LEN:I = 0x40

.field public static final FHOST_STRUCTURE_SIZE:I = 0x1b18

.field public static final FHOST_TIMEZONE_LEN:I = 0x80

.field public static final FHOST_UNIQUE_LEN:I = 0x40

.field public static final FHOST_USERNAME_LEN:I = 0x1ec

.field public static final FHOST_VERSION:I = 0x1020000

.field public static final FHOST_VERSION_MAJOR:I = 0x1000000

.field public static final NASINFO_TIMEOUT:I = 0x78

.field public static final OS_NAME_DSM:Ljava/lang/String; = "DSM"

.field public static final OS_NAME_SRM:Ljava/lang/String; = "SRM"

.field public static final SYNO_USERNAME_UTF32_MAX:I = 0x40

.field public static final SYNO_USERNAME_UTF8_MAX:I = 0x1ec

.field public static final SYNO_USER_PLAIN_PWD_UTF8_MAX:I = 0x300


# instance fields
.field iDisplayed:J

.field iIPUnknownStatus:J

.field public mDataByte:[B

.field szAdmMail1:[B

.field szAdmMail2:[B

.field szApltPasswd:[B

.field szDateTime:[B

.field szDomain:[B

.field szDomain2:[B

.field szDomain3:[B

.field szDomain4:[B

.field szDsmModel:[B

.field szDsmVersion:[B

.field szFilerStatus:[B

.field szFirstNicMac:[B

.field szLangDisplay:[B

.field szLangMail:[B

.field szMac:[B

.field szNTP1:[B

.field szNTP2:[B

.field szNTPPeriod:[B

.field szName:[B

.field szNewSerial:[B

.field szOsName:[B

.field szPasswd:[B

.field szSMTP:[B

.field szSerial:[B

.field szTimeZone:[B

.field szUSBDevice1:[B

.field szUSBDevice2:[B

.field szUSBDeviceModel1:[B

.field szUSBDeviceModel2:[B

.field szUnique:[B

.field szUserName:[B

.field uid:J

.field ulAdminHttp:J

.field ulAdminHttps:J

.field ulBuild:J

.field ulCmsSlave:J

.field ulCodePage:J

.field ulConfigured:J

.field ulConnect:J

.field ulDNS:J

.field ulDNS2:J

.field ulDNS3:J

.field ulDhcp:J

.field ulEnableNTP:J

.field ulEnableWriteCache:J

.field ulErrCode:J

.field ulExpireTime:J

.field ulFTPCodePage:J

.field ulFiaPacket:J

.field ulFilerStatusID:J

.field ulFindHostVersion:J

.field ulGateway:J

.field ulGuest:J

.field ulIP:J

.field ulLangSort:J

.field ulModel:J

.field ulNFSCodePage:J

.field ulNetMask:J

.field ulOutIfIndex:J

.field ulPacketType:J

.field ulProgress:J

.field ulRemoteIP:J

.field ulSendTestMail:J

.field ulSupportRAID:J

.field ulSupportWOL:J

.field ulSupportWebInst:J

.field ulUSBDeviceType1:J

.field ulUSBDeviceType2:J

.field ulWINS:J

.field ulbmapSpareDisk:J

.field ullServiceBitmap:J


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x24

    new-array v1, v0, [B

    .line 529
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szName:[B

    new-array v1, v0, [B

    .line 534
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szMac:[B

    const/16 v1, 0x604

    new-array v2, v1, [B

    .line 539
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szPasswd:[B

    const/16 v2, 0x14

    new-array v3, v2, [B

    .line 544
    iput-object v3, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDevice1:[B

    new-array v3, v2, [B

    .line 549
    iput-object v3, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDevice2:[B

    const/16 v3, 0x104

    new-array v4, v3, [B

    .line 554
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDeviceModel1:[B

    new-array v4, v3, [B

    .line 559
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDeviceModel2:[B

    const/16 v4, 0x44

    new-array v5, v4, [B

    .line 564
    iput-object v5, p0, Lcom/synology/sylib/history/task/NASInfo;->szUnique:[B

    const/16 v5, 0xc

    new-array v6, v5, [B

    .line 569
    iput-object v6, p0, Lcom/synology/sylib/history/task/NASInfo;->szSerial:[B

    new-array v6, v0, [B

    .line 576
    iput-object v6, p0, Lcom/synology/sylib/history/task/NASInfo;->szFirstNicMac:[B

    new-array v4, v4, [B

    .line 583
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szFilerStatus:[B

    new-array v4, v3, [B

    .line 588
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain:[B

    new-array v4, v3, [B

    .line 593
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain2:[B

    new-array v4, v3, [B

    .line 598
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain3:[B

    new-array v4, v3, [B

    .line 603
    iput-object v4, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain4:[B

    new-array v1, v1, [B

    .line 608
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szApltPasswd:[B

    new-array v1, v2, [B

    .line 613
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szDateTime:[B

    const/16 v1, 0x84

    new-array v2, v1, [B

    .line 618
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szTimeZone:[B

    new-array v2, v5, [B

    .line 623
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTPPeriod:[B

    new-array v2, v3, [B

    .line 628
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTP1:[B

    new-array v2, v3, [B

    .line 633
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTP2:[B

    new-array v2, v0, [B

    .line 638
    iput-object v2, p0, Lcom/synology/sylib/history/task/NASInfo;->szLangDisplay:[B

    new-array v0, v0, [B

    .line 643
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szLangMail:[B

    new-array v0, v3, [B

    .line 648
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szSMTP:[B

    new-array v0, v1, [B

    .line 653
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szAdmMail1:[B

    new-array v0, v1, [B

    .line 658
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szAdmMail2:[B

    const/16 v0, 0x1f0

    new-array v0, v0, [B

    .line 663
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUserName:[B

    const/16 v0, 0x8

    new-array v1, v0, [B

    .line 668
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szDsmVersion:[B

    const/16 v1, 0x30

    new-array v1, v1, [B

    .line 673
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szDsmModel:[B

    const/16 v1, 0x20

    new-array v1, v1, [B

    .line 968
    iput-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szNewSerial:[B

    new-array v0, v0, [B

    .line 974
    iput-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szOsName:[B

    return-void
.end method

.method private getUnsignedByte(B)I
    .locals 0

    if-gez p1, :cond_0

    add-int/lit16 p1, p1, 0x100

    :cond_0
    return p1
.end method

.method public static needInstall(J)Z
    .locals 3

    const-wide/16 v0, 0x2

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    const-wide/16 v0, 0x4

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    const-wide/16 v0, 0xb

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    const-wide/16 v0, 0xe

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private readByte([BI[BI)V
    .locals 1

    .line 506
    array-length v0, p3

    if-gt p4, v0, :cond_0

    goto :goto_0

    :cond_0
    array-length p4, p3

    :goto_0
    const/4 v0, 0x0

    .line 507
    invoke-static {p1, p2, p3, v0, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private readUnsignedInt([BI)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x3

    :goto_0
    if-lez v2, :cond_0

    add-int v3, p2, v2

    .line 481
    aget-byte v3, p1, v3

    invoke-direct {p0, v3}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v0, v3

    const-wide/16 v3, 0x100

    mul-long v0, v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 484
    :cond_0
    aget-byte p1, p1, p2

    invoke-direct {p0, p1}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result p1

    int-to-long p1, p1

    add-long/2addr v0, p1

    return-wide v0
.end method

.method private readUnsignedLong([BI)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    :goto_0
    if-lez v2, :cond_0

    add-int v3, p2, v2

    .line 492
    aget-byte v3, p1, v3

    invoke-direct {p0, v3}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v0, v3

    const-wide/16 v3, 0x100

    mul-long v0, v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 495
    :cond_0
    aget-byte p1, p1, p2

    invoke-direct {p0, p1}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result p1

    int-to-long p1, p1

    add-long/2addr v0, p1

    return-wide v0
.end method


# virtual methods
.method public getAdminPort()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->ulAdminHttp:J

    return-wide v0
.end method

.method public getConfigured()J
    .locals 2

    .line 71
    iget-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->ulConfigured:J

    return-wide v0
.end method

.method public getDSIP()Ljava/lang/String;
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 81
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulIP:J

    mul-int/lit8 v0, v1, 0x8

    shr-long/2addr v3, v0

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getDSName()Ljava/lang/String;
    .locals 2

    .line 63
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szName:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMacAddress()Ljava/lang/String;
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szMac:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOSName()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szOsName:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSerial()Ljava/lang/String;
    .locals 2

    .line 89
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szNewSerial:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    return-object v0

    .line 93
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/history/task/NASInfo;->szSerial:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 2

    .line 101
    iget-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->ulBuild:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isIPAvailable()Z
    .locals 5

    .line 55
    iget-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->ulIP:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSupportWebInst()Z
    .locals 5

    .line 74
    iget-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->ulSupportWebInst:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public readData([BI)V
    .locals 5

    const/4 v0, 0x0

    .line 112
    invoke-direct {p0, p1, v0}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->iIPUnknownStatus:J

    const/4 v0, 0x4

    .line 114
    invoke-direct {p0, p1, v0}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/sylib/history/task/NASInfo;->iDisplayed:J

    const/16 v0, 0x8

    :goto_0
    if-ge v0, p2, :cond_8

    add-int/lit8 v1, v0, 0x1

    .line 118
    aget-byte v0, p1, v0

    invoke-direct {p0, v0}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result v0

    add-int/lit8 v2, v1, 0x1

    .line 119
    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/synology/sylib/history/task/NASInfo;->getUnsignedByte(B)I

    move-result v1

    const/4 v3, 0x1

    if-eq v0, v3, :cond_7

    const/16 v3, 0x60

    if-eq v0, v3, :cond_6

    const/16 v3, 0x80

    if-eq v0, v3, :cond_5

    const/16 v3, 0xba

    if-eq v0, v3, :cond_4

    const/16 v3, 0x70

    if-eq v0, v3, :cond_3

    const/16 v3, 0x71

    if-eq v0, v3, :cond_2

    const/16 v3, 0xc0

    if-eq v0, v3, :cond_1

    const/16 v3, 0xc1

    if-eq v0, v3, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    packed-switch v0, :pswitch_data_2

    packed-switch v0, :pswitch_data_3

    packed-switch v0, :pswitch_data_4

    packed-switch v0, :pswitch_data_5

    packed-switch v0, :pswitch_data_6

    goto/16 :goto_1

    .line 452
    :pswitch_0
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulConfigured:J

    goto/16 :goto_1

    .line 448
    :pswitch_1
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulExpireTime:J

    goto/16 :goto_1

    .line 444
    :pswitch_2
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedLong([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ullServiceBitmap:J

    goto/16 :goto_1

    .line 440
    :pswitch_3
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulFindHostVersion:J

    goto/16 :goto_1

    .line 436
    :pswitch_4
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulOutIfIndex:J

    goto/16 :goto_1

    .line 432
    :pswitch_5
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szFirstNicMac:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 428
    :pswitch_6
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szFilerStatus:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 424
    :pswitch_7
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulFilerStatusID:J

    goto/16 :goto_1

    .line 414
    :pswitch_8
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulSupportWOL:J

    goto/16 :goto_1

    .line 410
    :pswitch_9
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulGuest:J

    goto/16 :goto_1

    .line 406
    :pswitch_a
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulProgress:J

    goto/16 :goto_1

    .line 402
    :pswitch_b
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDsmModel:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 398
    :pswitch_c
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDsmVersion:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 394
    :pswitch_d
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulAdminHttps:J

    goto/16 :goto_1

    .line 390
    :pswitch_e
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulAdminHttp:J

    goto/16 :goto_1

    .line 386
    :pswitch_f
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulbmapSpareDisk:J

    goto/16 :goto_1

    .line 382
    :pswitch_10
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szSerial:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 360
    :pswitch_11
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulUSBDeviceType2:J

    goto/16 :goto_1

    .line 356
    :pswitch_12
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulUSBDeviceType1:J

    goto/16 :goto_1

    .line 352
    :pswitch_13
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDeviceModel2:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 348
    :pswitch_14
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDeviceModel1:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 344
    :pswitch_15
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDevice2:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 340
    :pswitch_16
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUSBDevice1:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 327
    :pswitch_17
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUserName:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 323
    :pswitch_18
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulBuild:J

    goto/16 :goto_1

    .line 319
    :pswitch_19
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulModel:J

    goto/16 :goto_1

    .line 315
    :pswitch_1a
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulEnableWriteCache:J

    goto/16 :goto_1

    .line 311
    :pswitch_1b
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulSendTestMail:J

    goto/16 :goto_1

    .line 307
    :pswitch_1c
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szAdmMail2:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 303
    :pswitch_1d
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szAdmMail1:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 299
    :pswitch_1e
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szSMTP:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 295
    :pswitch_1f
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulFTPCodePage:J

    goto/16 :goto_1

    .line 291
    :pswitch_20
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulNFSCodePage:J

    goto/16 :goto_1

    .line 287
    :pswitch_21
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulCodePage:J

    goto/16 :goto_1

    .line 283
    :pswitch_22
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szLangMail:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 279
    :pswitch_23
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulLangSort:J

    goto/16 :goto_1

    .line 275
    :pswitch_24
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szLangDisplay:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 271
    :pswitch_25
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTP2:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 267
    :pswitch_26
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTP1:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 263
    :pswitch_27
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szNTPPeriod:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 259
    :pswitch_28
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulEnableNTP:J

    goto/16 :goto_1

    .line 255
    :pswitch_29
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szTimeZone:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 251
    :pswitch_2a
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDateTime:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 247
    :pswitch_2b
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDNS3:J

    goto/16 :goto_1

    .line 243
    :pswitch_2c
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain4:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 239
    :pswitch_2d
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain3:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 235
    :pswitch_2e
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain2:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 231
    :pswitch_2f
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szApltPasswd:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 227
    :pswitch_30
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulWINS:J

    goto/16 :goto_1

    .line 223
    :pswitch_31
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szPasswd:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 219
    :pswitch_32
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szMac:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 215
    :pswitch_33
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 211
    :pswitch_34
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDNS2:J

    goto/16 :goto_1

    .line 207
    :pswitch_35
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDNS:J

    goto/16 :goto_1

    .line 203
    :pswitch_36
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulGateway:J

    goto/16 :goto_1

    .line 199
    :pswitch_37
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulNetMask:J

    goto/16 :goto_1

    .line 195
    :pswitch_38
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulIP:J

    goto/16 :goto_1

    .line 191
    :pswitch_39
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szName:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 187
    :pswitch_3a
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDhcp:J

    goto/16 :goto_1

    .line 183
    :pswitch_3b
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulErrCode:J

    goto/16 :goto_1

    .line 179
    :pswitch_3c
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulRemoteIP:J

    goto/16 :goto_1

    .line 175
    :pswitch_3d
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulWINS:J

    goto/16 :goto_1

    .line 171
    :pswitch_3e
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szPasswd:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 167
    :pswitch_3f
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szMac:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 163
    :pswitch_40
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulConnect:J

    goto/16 :goto_1

    .line 159
    :pswitch_41
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szDomain:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto/16 :goto_1

    .line 155
    :pswitch_42
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDNS2:J

    goto :goto_1

    .line 151
    :pswitch_43
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDNS:J

    goto :goto_1

    .line 147
    :pswitch_44
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulGateway:J

    goto :goto_1

    .line 143
    :pswitch_45
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulNetMask:J

    goto :goto_1

    .line 139
    :pswitch_46
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulIP:J

    goto :goto_1

    .line 135
    :pswitch_47
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szName:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto :goto_1

    .line 131
    :pswitch_48
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulDhcp:J

    goto :goto_1

    .line 460
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szOsName:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto :goto_1

    .line 456
    :cond_1
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szNewSerial:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto :goto_1

    .line 374
    :cond_2
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulSupportRAID:J

    goto :goto_1

    .line 370
    :cond_3
    iget-object v0, p0, Lcom/synology/sylib/history/task/NASInfo;->szUnique:[B

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/synology/sylib/history/task/NASInfo;->readByte([BI[BI)V

    goto :goto_1

    .line 465
    :cond_4
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulSupportWebInst:J

    goto :goto_1

    .line 419
    :cond_5
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulCmsSlave:J

    goto :goto_1

    .line 365
    :cond_6
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->uid:J

    goto :goto_1

    .line 127
    :cond_7
    invoke-direct {p0, p1, v2}, Lcom/synology/sylib/history/task/NASInfo;->readUnsignedInt([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/synology/sylib/history/task/NASInfo;->ulPacketType:J

    :goto_1
    add-int v0, v2, v1

    goto/16 :goto_0

    :cond_8
    return-void

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1e
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x29
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x40
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x50
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x73
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0xa0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
