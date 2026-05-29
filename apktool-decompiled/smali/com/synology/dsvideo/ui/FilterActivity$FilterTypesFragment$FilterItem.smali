.class public Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;
.super Ljava/lang/Object;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FilterItem"
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->name:Ljava/lang/String;

    .line 82
    iput-object p3, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getFilterType()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$FilterItem;->name:Ljava/lang/String;

    return-object v0
.end method
