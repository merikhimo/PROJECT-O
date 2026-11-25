.bytecode 49.0
.class public Account
.super java/lang/Object

.field public balance I

.method public <init>(I)V
    .limit stack 64
    .limit locals 2
    aload_0
    invokespecial java/lang/Object/<init>()V
    aload_0
    ldc 0
    putfield Account/balance I
    aload_0
    iload 1
    putfield Account/balance I
    return
.end method

.method public deposit(I)V
    .limit stack 64
    .limit locals 2
    iload 1
    ldc 0
    if_icmpgt L1
    iconst_0
    goto L2
L1:
    iconst_1
L2:
    ifeq L0
    aload_0
    aload_0
    getfield Account/balance I
    iload 1
    iadd
    putfield Account/balance I
L0:
    return
.end method

.method public getBalance()I
    .limit stack 64
    .limit locals 1
    aload_0
    getfield Account/balance I
    ireturn
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new Account
    dup
    aload_0
    ldc 0
    aaload
    invokestatic java/lang/Integer/parseInt(Ljava/lang/String;)I
    invokespecial Account/<init>(I)V
    pop
    return
.end method

