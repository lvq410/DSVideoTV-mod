.class public Lcom/synology/dsvideo/model/vo/prarms/HlsParam;
.super Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;
.source "HlsParam.java"


# instance fields
.field private force_open_vte:Z

.field private profile:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/synology/dsvideo/model/vo/prarms/AbsTranscodeParam;-><init>()V

    return-void
.end method


# virtual methods
.method public getProfile()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->profile:Ljava/lang/String;

    return-object v0
.end method

.method public isForceOpenVte()Z
    .locals 1

    .line 16
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->force_open_vte:Z

    return v0
.end method

.method public setForceOpenVte(Z)V
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->force_open_vte:Z

    return-void
.end method

.method public setProfile(Ljava/lang/String;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/synology/dsvideo/model/vo/prarms/HlsParam;->profile:Ljava/lang/String;

    return-void
.end method
