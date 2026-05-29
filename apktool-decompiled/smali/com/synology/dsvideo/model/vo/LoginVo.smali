.class public Lcom/synology/dsvideo/model/vo/LoginVo;
.super Ljava/lang/Object;
.source "LoginVo.java"


# instance fields
.field private did:Ljava/lang/String;

.field private is_portal_port:Z

.field private sid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDID()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/LoginVo;->did:Ljava/lang/String;

    return-object v0
.end method

.method public getSID()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/synology/dsvideo/model/vo/LoginVo;->sid:Ljava/lang/String;

    return-object v0
.end method

.method public isPortalPort()Z
    .locals 1

    .line 9
    iget-boolean v0, p0, Lcom/synology/dsvideo/model/vo/LoginVo;->is_portal_port:Z

    return v0
.end method
