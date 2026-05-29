.class public Lcom/synology/sylib/util/ObjectFileUtilities;
.super Ljava/lang/Object;
.source "ObjectFileUtilities.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBaseGsonFireBuilder()Lio/gsonfire/GsonFireBuilder;
    .locals 2

    .line 21
    new-instance v0, Lio/gsonfire/GsonFireBuilder;

    invoke-direct {v0}, Lio/gsonfire/GsonFireBuilder;-><init>()V

    .line 22
    sget-object v1, Lio/gsonfire/DateSerializationPolicy;->rfc3339Date:Lio/gsonfire/DateSerializationPolicy;

    invoke-virtual {v0, v1}, Lio/gsonfire/GsonFireBuilder;->dateSerializationPolicy(Lio/gsonfire/DateSerializationPolicy;)Lio/gsonfire/GsonFireBuilder;

    return-object v0
.end method

.method private static getTempFile(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 94
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "temp-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static loadObjectByJsonFile(Lcom/google/gson/Gson;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/Gson;",
            "Ljava/io/File;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 67
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 73
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 74
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :try_start_1
    invoke-virtual {p0, v2, p2}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 82
    invoke-static {v2}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 84
    invoke-static {p1}, Lcom/synology/sylib/util/ObjectFileUtilities;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 85
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 86
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    move-object v2, v1

    .line 78
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 82
    invoke-static {v2}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 84
    invoke-static {p1}, Lcom/synology/sylib/util/ObjectFileUtilities;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 85
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 86
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    return-object v1

    :catchall_1
    move-exception p0

    move-object v1, v2

    .line 82
    :goto_1
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 84
    invoke-static {p1}, Lcom/synology/sylib/util/ObjectFileUtilities;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 85
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 86
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 88
    :cond_3
    throw p0
.end method

.method public static loadObjectByJsonFile(Lcom/google/gson/GsonBuilder;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/GsonBuilder;",
            "Ljava/io/File;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/synology/sylib/util/ObjectFileUtilities;->loadObjectByJsonFile(Lcom/google/gson/Gson;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static loadObjectByJsonFile(Lio/gsonfire/GsonFireBuilder;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/gsonfire/GsonFireBuilder;",
            "Ljava/io/File;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Lio/gsonfire/GsonFireBuilder;->createGsonBuilder()Lcom/google/gson/GsonBuilder;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/synology/sylib/util/ObjectFileUtilities;->loadObjectByJsonFile(Lcom/google/gson/GsonBuilder;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static loadObjectByJsonFile(Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 55
    invoke-static {}, Lcom/synology/sylib/util/ObjectFileUtilities;->getBaseGsonFireBuilder()Lio/gsonfire/GsonFireBuilder;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/synology/sylib/util/ObjectFileUtilities;->loadObjectByJsonFile(Lio/gsonfire/GsonFireBuilder;Ljava/io/File;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static saveObjectToJsonFile(Lcom/google/gson/Gson;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/Gson;",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 39
    invoke-static {p1}, Lcom/synology/sylib/util/ObjectFileUtilities;->getTempFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 43
    :try_start_0
    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 44
    :try_start_1
    invoke-virtual {p0, p2, p3, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/reflect/Type;Ljava/lang/Appendable;)V

    .line 45
    invoke-virtual {v2}, Ljava/io/FileWriter;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    invoke-static {v2}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_2

    :catch_0
    move-exception p0

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    .line 47
    :goto_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 49
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 51
    :goto_1
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-void

    .line 49
    :goto_2
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 50
    throw p0
.end method

.method public static saveObjectToJsonFile(Lcom/google/gson/GsonBuilder;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/gson/GsonBuilder;",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/synology/sylib/util/ObjectFileUtilities;->saveObjectToJsonFile(Lcom/google/gson/Gson;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method

.method public static saveObjectToJsonFile(Lio/gsonfire/GsonFireBuilder;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/gsonfire/GsonFireBuilder;",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lio/gsonfire/GsonFireBuilder;->createGsonBuilder()Lcom/google/gson/GsonBuilder;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/synology/sylib/util/ObjectFileUtilities;->saveObjectToJsonFile(Lcom/google/gson/GsonBuilder;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method

.method public static saveObjectToJsonFile(Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 27
    invoke-static {}, Lcom/synology/sylib/util/ObjectFileUtilities;->getBaseGsonFireBuilder()Lio/gsonfire/GsonFireBuilder;

    move-result-object v0

    invoke-static {v0, p0, p1, p2}, Lcom/synology/sylib/util/ObjectFileUtilities;->saveObjectToJsonFile(Lio/gsonfire/GsonFireBuilder;Ljava/io/File;Ljava/lang/Object;Ljava/lang/Class;)V

    return-void
.end method
