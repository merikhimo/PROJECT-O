.bytecode 49.0
.class public BankTest
.super java/lang/Object


.method public <init>()V
    .limit stack 64
    .limit locals 3
    aload_0
    invokespecial java/lang/Object/<init>()V
    new SavingsAccount
    dup
    ldc 1000
    ldc 10
    invokespecial SavingsAccount/<init>(II)V
    astore 1
    aload 1
    ldc 200
    invokevirtual SavingsAccount/deposit(I)V
    aload 1
    ldc 100
    ldc 50
    invokevirtual SavingsAccount/deposit(II)V
    aload 1
    ldc 1
    invokevirtual SavingsAccount/applyInterest(I)V
    aload 1
    invokevirtual SavingsAccount/getBalance()I
    istore 2
    return
.end method

.method public static main([Ljava/lang/String;)V
    .limit stack 64
    .limit locals 2
    new BankTest
    dup
    invokespecial BankTest/<init>()V
    pop
    return
.end method

