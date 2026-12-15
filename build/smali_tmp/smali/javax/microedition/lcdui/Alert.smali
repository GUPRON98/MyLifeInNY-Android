.class public Ljavax/microedition/lcdui/Alert;
.super Ljavax/microedition/lcdui/Displayable;
.source "Alert.java"


# static fields
.field public static final FOREVER:I = -0x2


# instance fields
.field private alertType:Ljavax/microedition/lcdui/AlertType;

.field private image:Ljavax/microedition/lcdui/Image;

.field private text:Ljava/lang/String;

.field private timeout:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Ljavax/microedition/lcdui/Displayable;-><init>(Ljava/lang/String;)V

    .line 12
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljavax/microedition/lcdui/Image;Ljavax/microedition/lcdui/AlertType;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Ljavax/microedition/lcdui/Displayable;-><init>(Ljava/lang/String;)V

    .line 16
    iput-object p2, p0, Ljavax/microedition/lcdui/Alert;->text:Ljava/lang/String;

    .line 17
    iput-object p3, p0, Ljavax/microedition/lcdui/Alert;->image:Ljavax/microedition/lcdui/Image;

    .line 18
    iput-object p4, p0, Ljavax/microedition/lcdui/Alert;->alertType:Ljavax/microedition/lcdui/AlertType;

    .line 19
    return-void
.end method


# virtual methods
.method public getImage()Ljavax/microedition/lcdui/Image;
    .locals 1

    .line 42
    iget-object v0, p0, Ljavax/microedition/lcdui/Alert;->image:Ljavax/microedition/lcdui/Image;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Ljavax/microedition/lcdui/Alert;->text:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    .line 26
    iget v0, p0, Ljavax/microedition/lcdui/Alert;->timeout:I

    return v0
.end method

.method public getType()Ljavax/microedition/lcdui/AlertType;
    .locals 1

    .line 50
    iget-object v0, p0, Ljavax/microedition/lcdui/Alert;->alertType:Ljavax/microedition/lcdui/AlertType;

    return-object v0
.end method

.method public setImage(Ljavax/microedition/lcdui/Image;)V
    .locals 0

    .line 38
    iput-object p1, p0, Ljavax/microedition/lcdui/Alert;->image:Ljavax/microedition/lcdui/Image;

    .line 39
    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Ljavax/microedition/lcdui/Alert;->text:Ljava/lang/String;

    .line 31
    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 22
    iput p1, p0, Ljavax/microedition/lcdui/Alert;->timeout:I

    .line 23
    return-void
.end method

.method public setType(Ljavax/microedition/lcdui/AlertType;)V
    .locals 0

    .line 46
    iput-object p1, p0, Ljavax/microedition/lcdui/Alert;->alertType:Ljavax/microedition/lcdui/AlertType;

    .line 47
    return-void
.end method
