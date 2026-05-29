.class public Lcom/synology/sylib/history/SynoApplication;
.super Ljava/lang/Object;
.source "SynoApplication.java"


# static fields
.field public static final DSAUDIO:Ljava/lang/String; = "com.synology.dsaudio"

.field public static final DSCAM:Ljava/lang/String; = "com.synology.dscam"

.field public static final DSCLOUD:Ljava/lang/String; = "com.synology.dscloud"

.field public static final DSDOWNLOAD:Ljava/lang/String; = "com.synology.dsdownload"

.field public static final DSDRIVE:Ljava/lang/String; = "com.synology.dsdrive"

.field public static final DSFILE:Ljava/lang/String; = "com.synology.dsfile"

.field public static final DSFINDER:Ljava/lang/String; = "com.synology.dsfinder"

.field public static final DSMAIL:Ljava/lang/String; = "com.synology.dsmail"

.field public static final DSMOMENT:Ljava/lang/String; = "com.synology.projectdali"

.field public static final DSMOMENT_PACKAGE_NAME:Ljava/lang/String; = "com.synology.moments"

.field public static final DSNOTE:Ljava/lang/String; = "com.synology.dsnote"

.field public static final DSPHOTO:Ljava/lang/String; = "com.synology.dsphoto"

.field public static final DSROUTER:Ljava/lang/String; = "com.synology.dsrouter"

.field public static final DSVIDEO:Ljava/lang/String; = "com.synology.dsvideo"

.field public static final KEY_APP_NAME:Ljava/lang/String; = "com.synology.app.name"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHistoryAppName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "com.synology.moments"

    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "com.synology.projectdali"

    return-object p0

    .line 40
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static needLatestFullInfo(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "com.synology.projectdali"

    .line 27
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "com.synology.dsdrive"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method
