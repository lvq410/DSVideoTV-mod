.class public Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;
.super Ljava/lang/Object;
.source "CgiEncryption.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/util/CgiEncryption;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TestingConfig"
.end annotation


# instance fields
.field private provider:Ljava/security/Provider;

.field private random:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>(Ljava/security/Provider;Ljava/security/SecureRandom;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->provider:Ljava/security/Provider;

    .line 31
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->random:Ljava/security/SecureRandom;

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;)Ljava/security/Provider;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->provider:Ljava/security/Provider;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;)Ljava/security/SecureRandom;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/util/CgiEncryption$TestingConfig;->random:Ljava/security/SecureRandom;

    return-object p0
.end method
