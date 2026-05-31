.class public Lcom/synology/dsvideo/PlaybackKeepAliveService;
.super Landroid/app/Service;
.source "PlaybackKeepAliveService.java"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "playback_keepalive"

.field private static final NOTIFICATION_ID:I = 0x3e9


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method public static start(Landroid/content/Context;)V
    .locals 3

    .line 27
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/PlaybackKeepAliveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 29
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    :goto_0
    goto :goto_1

    .line 33
    :catch_0
    move-exception p0

    .line 36
    :goto_1
    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 2

    .line 43
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/PlaybackKeepAliveService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    goto :goto_0

    .line 44
    :catch_0
    move-exception p0

    .line 47
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 86
    const/4 p1, 0x0

    return-object p1
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    .line 52
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 p2, 0x2

    const-string p3, "playback_keepalive"

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_0

    .line 53
    new-instance p1, Landroid/app/NotificationChannel;

    const-string v1, "\u64ad\u653e\u4fdd\u6d3b"

    invoke-direct {p1, p3, v1, p2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 57
    const-string v1, "\u5916\u90e8\u64ad\u653e\u5668\u64ad\u653e\u671f\u95f4\u4fdd\u6301\u5e94\u7528\u5b58\u6d3b"

    invoke-virtual {p1, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 58
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 59
    if-eqz v1, :cond_0

    .line 60
    invoke-virtual {v1, p1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 65
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v1, "\u6b63\u5728\u4f7f\u7528\u5916\u90e8\u64ad\u653e\u5668"

    const-string v2, "DS Video"

    const v3, 0x1080024

    if-lt p1, v0, :cond_1

    .line 66
    new-instance p1, Landroid/app/Notification$Builder;

    invoke-direct {p1, p0, p3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 68
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 69
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 70
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    goto :goto_0

    .line 72
    :cond_1
    new-instance p1, Landroid/app/Notification$Builder;

    invoke-direct {p1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {p1, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 74
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 75
    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 76
    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 80
    :goto_0
    const/16 p3, 0x3e9

    invoke-virtual {p0, p3, p1}, Lcom/synology/dsvideo/PlaybackKeepAliveService;->startForeground(ILandroid/app/Notification;)V

    .line 81
    return p2
.end method
