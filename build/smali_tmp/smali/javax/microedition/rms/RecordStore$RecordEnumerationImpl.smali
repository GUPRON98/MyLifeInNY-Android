.class Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;
.super Ljava/lang/Object;
.source "RecordStore.java"

# interfaces
.implements Ljavax/microedition/rms/RecordEnumeration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljavax/microedition/rms/RecordStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordEnumerationImpl"
.end annotation


# instance fields
.field private cursor:I

.field private final idList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final rs:Ljavax/microedition/rms/RecordStore;


# direct methods
.method public constructor <init>(Ljavax/microedition/rms/RecordStore;Ljava/util/ArrayList;Ljavax/microedition/rms/RecordFilter;Ljavax/microedition/rms/RecordComparator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/microedition/rms/RecordStore;",
            "Ljava/util/ArrayList<",
            "[B>;",
            "Ljavax/microedition/rms/RecordFilter;",
            "Ljavax/microedition/rms/RecordComparator;",
            ")V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    iput-object p4, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    .line 92
    const/4 p4, 0x0

    iput p4, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    .line 95
    iput-object p1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->rs:Ljavax/microedition/rms/RecordStore;

    .line 96
    nop

    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p4, p1, :cond_2

    .line 97
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 98
    if-eqz p1, :cond_1

    if-eqz p3, :cond_0

    invoke-interface {p3, p1}, Ljavax/microedition/rms/RecordFilter;->matches([B)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 99
    :cond_0
    iget-object p1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    add-int/lit8 v0, p4, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 102
    :cond_2
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 153
    return-void
.end method

.method public hasNextElement()Z
    .locals 2

    .line 139
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    iget-object v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasPreviousElement()Z
    .locals 1

    .line 143
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isKeptUpdated()Z
    .locals 1

    .line 152
    const/4 v0, 0x0

    return v0
.end method

.method public keepUpdated(Z)V
    .locals 0

    .line 151
    return-void
.end method

.method public nextRecord()[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/rms/InvalidRecordIDException;,
            Ljavax/microedition/rms/RecordStoreException;
        }
    .end annotation

    .line 109
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    iget-object v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 112
    iget-object v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    iget v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 113
    iget-object v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->rs:Ljavax/microedition/rms/RecordStore;

    invoke-virtual {v1, v0}, Ljavax/microedition/rms/RecordStore;->getRecord(I)[B

    move-result-object v0

    return-object v0

    .line 110
    :cond_0
    new-instance v0, Ljavax/microedition/rms/InvalidRecordIDException;

    const-string v1, "No more records"

    invoke-direct {v0, v1}, Ljavax/microedition/rms/InvalidRecordIDException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nextRecordId()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/rms/InvalidRecordIDException;
        }
    .end annotation

    .line 117
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    iget-object v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 120
    iget-object v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    iget v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 118
    :cond_0
    new-instance v0, Ljavax/microedition/rms/InvalidRecordIDException;

    const-string v1, "No more records"

    invoke-direct {v0, v1}, Ljavax/microedition/rms/InvalidRecordIDException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public numRecords()I
    .locals 1

    .line 105
    iget-object v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public previousRecord()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/rms/InvalidRecordIDException;,
            Ljavax/microedition/rms/RecordStoreException;
        }
    .end annotation

    .line 124
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    if-lez v0, :cond_0

    .line 127
    iget-object v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    iget v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 128
    iget-object v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->rs:Ljavax/microedition/rms/RecordStore;

    invoke-virtual {v1, v0}, Ljavax/microedition/rms/RecordStore;->getRecord(I)[B

    move-result-object v0

    return-object v0

    .line 125
    :cond_0
    new-instance v0, Ljavax/microedition/rms/InvalidRecordIDException;

    const-string v1, "No previous records"

    invoke-direct {v0, v1}, Ljavax/microedition/rms/InvalidRecordIDException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public previousRecordId()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/rms/InvalidRecordIDException;
        }
    .end annotation

    .line 132
    iget v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    if-lez v0, :cond_0

    .line 135
    iget-object v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->idList:Ljava/util/ArrayList;

    iget v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 133
    :cond_0
    new-instance v0, Ljavax/microedition/rms/InvalidRecordIDException;

    const-string v1, "No previous records"

    invoke-direct {v0, v1}, Ljavax/microedition/rms/InvalidRecordIDException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public rebuild()V
    .locals 0

    .line 150
    return-void
.end method

.method public reset()V
    .locals 1

    .line 147
    const/4 v0, 0x0

    iput v0, p0, Ljavax/microedition/rms/RecordStore$RecordEnumerationImpl;->cursor:I

    .line 148
    return-void
.end method
