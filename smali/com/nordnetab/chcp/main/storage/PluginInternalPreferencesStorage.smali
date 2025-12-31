.class public Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;
.super Ljava/lang/Object;
.source "PluginInternalPreferencesStorage.java"

# interfaces
.implements Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/nordnetab/chcp/main/storage/IObjectPreferenceStorage<",
        "Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;",
        ">;"
    }
.end annotation


# static fields
.field private static final PREF_FILE_NAME:Ljava/lang/String; = "chcp_plugin_config_pref"

.field private static final PREF_KEY:Ljava/lang/String; = "config_json"


# instance fields
.field private preferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    const-string v0, "chcp_plugin_config_pref"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;->preferences:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public loadFromPreference()Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;
    .locals 3

    .line 46
    iget-object v0, p0, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "config_json"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object v2

    .line 51
    :cond_0
    invoke-static {v0}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->fromJson(Ljava/lang/String;)Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic loadFromPreference()Ljava/lang/Object;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;->loadFromPreference()Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    move-result-object v0

    return-object v0
.end method

.method public storeInPreference(Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "config_json"

    invoke-virtual {p1}, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    return p1
.end method

.method public bridge synthetic storeInPreference(Ljava/lang/Object;)Z
    .locals 0

    .line 17
    check-cast p1, Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;

    invoke-virtual {p0, p1}, Lcom/nordnetab/chcp/main/storage/PluginInternalPreferencesStorage;->storeInPreference(Lcom/nordnetab/chcp/main/config/PluginInternalPreferences;)Z

    move-result p1

    return p1
.end method
