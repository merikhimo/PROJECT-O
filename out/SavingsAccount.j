.bytecode 49.0
.class public SavingsAccount
.super Account

.field public interestRate I

.method public <init>(II)V
    .limit stack 64
    .limit locals 3
    aload_0
    invokespecial Account/<init>()V
    aload_0
    ldc 5
    putfield SavingsAccount/interestRate I
    aload_0
    iload 1
    putfield SavingsAccount/balance I
    aload_0
    iload 2
    putfield SavingsAccount/interestRate I
    return
.end method

.method public deposit(II)V
    .limit stack 64
    .limit locals 3
    aload_0
    aload_0
    getfield SavingsAccount/balance I
    iload 1
    iadd
    iload 2
    iadd
    putfield SavingsAccount/balance I
    return
.end method

.method public applyInterest(I)V
    .limit stack 64
    .limit locals 4
    ldc 0
    istore 2
L0:
    iload 2
    iload 1
    if_icmplt L2
    iconst_0
    goto L3
L2:
    iconst_1
L3:
    ifeq L1
    aload_0
    getfield SavingsAccount/balance I
    aload_0
    getfield SavingsAccount/interestRate I
    imul
    ldc 100
    idiv
    istore 3
    aload_0
    aload_0
    getfield SavingsAccount/balance I
    iload 3
    iadd
    putfield SavingsAccount/balance I
    iload 2
    ldc 1
    iadd
    istore 2
    goto L0
L1:
    return
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new SavingsAccount
    dup
    aload_0
    ldc 0
    aaload
    invokestatic java/lang/Integer/parseInt(Ljava/lang/String;)I
    aload_0
    ldc 1
    aaload
    invokestatic java/lang/Integer/parseInt(Ljava/lang/String;)I
    invokespecial SavingsAccount/<init>(II)V
    pop
    return
.end method

