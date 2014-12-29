'
' A double precision floating point package for the Parallax Propeller
' (c) 2008 Pacito.Sys
' distributed under the terms of the LGPL v2.0
'

' the following line can be removed when not used in the simulator
'.section cog cog0

CON
' These flags are set when LOADA/LOADB are used and checked
' afterwards for easier hangling
' flags for zero
FLGA_Z = 1
FLGB_Z = 2
FLG_Z = 3
' flags for infinity
FLGA_INF = 4
FLGB_INF = 8
FLG_INF = 12
' FLags for Not a Number
FLGA_NAN = 16
FLGB_NAN = 32
FLG_NAN = 48
' errors
' Division by 0
FLG_ERR_DIV0 = 64
FLG_ERR_NSQRT = 128

DAT



' Adds two double precision numbers
' they should be already unpacked, result goes to R

dSUB           xor     rBSgn,cnt_h8     ' hanges sign of B

dADD           test    flags,#FLG_NAN|FLG_INF   wz
       if_nz   call    #dLOADRNAN
       if_nz   jmp     #dADD_ret

               mov     rt1,rASgn
               xor     rt1,rBSgn   wz 
       if_nz   jmp     #dSUB_1

               mov     rt1,rAExp
               subs    rt1,rBExp   wz
               abs     rt2,rt1
               mov     rRExp,rAExp
       if_z    jmp     #dADD_20

               cmp     rt1,#53   wc
       if_c    jmp     #dADD_5       ' shifts B
               cmp     rt2,#53   wc
       if_c    jmp     #dADD_10      ' shifts A
               cmp     rt1,#53   wc
       if_c    call    #dLOADBTOR
       if_nc   call    #dLOADATOR
               jmp     #dADD_ret

dADD_5         shr     rB,#1 wc
               rcr     rB1,#1
               djnz    rt2,#dADD_5
               jmp     #dADD_20

dADD_10        shr     rA,#1 wc
               rcr     rA1,#1
               djnz    rt2,#dADD_10
               mov     rRExp,rBExp

dADD_20        mov     rR1,rA1
               add     rR1,rB1   wc
               mov     rR,rA
               addx    rR,rB
               test    rR,cnt_bit54 wz
       if_nz   shr     rR,#1   wc
       if_nz   rcr     rR1,#1
       if_nz   add     rRExp,#1
               mov     rRSgn,rASgn

dADD_ret
dSUB_ret       ret

dSUB_1         mov     rt1,rAExp
               subs    rt1,rBExp wz
               abs     rt2,rt1
        if_z   jmp     #dSUB_10    ' subs, no shift, exponents are equal
               cmp     rt1,#53 wc
        if_c   jmp     #dSUB_5    ' shifts B
               cmp     rt2,#53 wc
        if_c   jmp     #dSUB_5
               cmp     rt1,#53 wc
        if_c   call    #dLOADBTOR
        if_nc  call    #dLOADATOR
               jmp     #dSUB_ret
 
' exp of A is bigger than exp of B
dSUB_5         shr     rB,#1   wc
               rcr     rB1,#1
               djnz    rt2,#dSUB_5
' R=A-B
               mov     rRSgn,rASgn    ' transfers sign
               mov     rRExp,rAExp
               mov     rR1,rA1
               sub     rR1,rB1   wc, wz
               mov     rR,rA
               subx    rR,rB   wz
       if_nz   jmp     #dSUB_25
               jmp     #dSUB_35

' exponents are equal, so check significand
dSUB_10        cmp     rA1,rB1   wc, wz
               cmpx    rA,rB wc, wz
    if_c       jmp     #dSUB_20          ' sig(A)<sig(B)
               jmp     #dSUB_35          ' numbers are equal

' B is bigger than A, we shift A and perform R=B-A
dSUB_15        shr     rA,#1   wc
               rcr     rA1,#1
               djnz    rt2,#dSUB_15
' R=B-A
dSUB_20        mov     rRSgn,rBSgn    ' transfers sign
               mov     rRExp,rBExp
               mov     rR1,rB1
               sub     rR1,rA1 wc
               mov     rR,rB
               subx    rR,rA
 
dSUB_25        mov     rt1,#53
dSUB_30        test    rR,cnt_bit53 wz
        if_nz  jmp     #dSUB_ret
               sub     rRExp,#1
               shl     rR1,#1  wc
               rcl     rR,#1
               djnz    rt1,#dSUB_30    ' normalizes
dSUB_35        call    #dLOADZTOR
               jmp     #dSUB_ret

' ********************************************************
' ****
' **** Multiplication R=A*B
 
dMUL           test    flags,#FLG_NAN|FLG_INF   wz
       if_nz   call    #dLOADRNAN
       if_nz   jmp     #dMUL_ret

               test    flags,#FLG_Z   wz
       if_z    call    #dLOADZTOR             ' if any of the numers are zero
       if_z    jmp     #dMUL_ret

               mov     rRExp,rAExp
               adds    rRExp,rBExp

               
' ** do not forget to check for overflow ;-)
               shl     rA,#11
               mov     rt1,rA1
               shl     rA1,#11
               shr     rt1,#21
               or      rA,rt1                 ' shifts to accomodate final product

               mov     rt4,#32                ' 32 bits first
               mov     rR,#0                  ' result significand
               mov     rR1,#0
               mov     rt1,#0
               mov     rt2,#0
               mov     rt3,#0
dMUL_10        shr     rB,#1   wc
               rcr     rB1,#1 wc
       if_nc   jmp     #dMUL_12
               add     rt2,rA1   wc
               addx    rt1,rA   wc
               addx    rR1,rt3   wc
dMUL_12        shl     rA1,#1   wc
               rcl     rA,#1  wc
               rcl     rt3,#1
               djnz    rt4,#dMUL_10
' 32 bits are done, now we multiply the other 21
               
               mov     rt2,#0
dMUL_15        shr     rB1,#1   wc 
       if_nc   jmp     #dMUL_17
               add     rt1,rA   wc
               addx    rR1,rt3   wc
               addx    rR,rt2
dMUL_17        shl     rA,#1  wc
               rcl     rt3,#1 wc
               rcl     rt2,#1
               tjnz    rB1,#dMUL_15

               test    rR,cnt_bit53   wz
        if_nz  add     rRExp,#1                ' increments exponent
        if_z   shl     rt1,#1   wc
        if_z   rcl     rR1,#1   wc
        if_z   rcl     rR,#1
 
               shl     rt1,#1   wc             ' rounds up
               addx    rR1,#0   wc
               addx    rR,#0
               test    rR,cnt_bit54   wz
        if_nz  add     rRExp,#1                ' increments exponent
        if_nz  shr     rR,#1   wc
        if_nz  rcr     rR1,#1

dMUL_20        mov     rRSgn,rASgn
               xor     rRSgn,rBSgn
dMUL_ret       ret

' double division, R=A/B
'

dDIV           test    flags,#FLG_NAN|FLG_INF   wz
       if_nz   call    #dLOADRNAN
       if_nz   jmp     #dDIV_ret

               test    flags,#FLG_Z  wz
       if_z    jmp     #dDIV_2
               test    flags,#FLGB_Z   wz
       if_nz   or      flags,#FLG_ERR_DIV0    ' x/0 (even 0/0)
       if_z    call    #dLOADZTOR             ' 0/x = 0
               jmp     #dDIV_ret

dDIV_2         mov     rRExp,rAExp
               subs    rRExp,rBExp

               shl     rA,#11
               mov     rt1,rA1
               shl     rA1,#11
               shr     rt1,#21
               or      rA,rt1                 ' shifts to accomodate final product

               shl     rB,#11
               mov     rt1,rB1
               shl     rB1,#11
               shr     rt1,#21
               or      rB,rt1                 ' shifts to accomodate final product

               mov     rt1,#53
               cmp     rA1,rB1   wc, wz
               cmpx    rA,rB   wc, wz
       if_c    jmp     #dDIV_4

       if_nz   sub     rt1,#1
               sub     rA1,rB1   wc
               subx    rA,rB

dDIV_4         shr     rB,#1   wc
               rcr     rB1,#1
               sub     rRExp,#1

               mov     rR1,#0
               mov     rR,#0   wc
dDIV_5         cmp     rA1,rB1   wc,wz
               cmpx    rA,rB   wc
       if_c    jmp     #dDIV_10
               sub     rA1,rB1   wc
               subx    rA,rB   wc

dDIV_10        rcl     rR1,#1   wc
               rcl     rR,#1   wc
               shl     rA1,#1  wc
               rcl     rA,#1
               djnz    rt1,#dDIV_5

               xor     rR,cnt_f
               xor     rR1,cnt_f
 
dDIV_20        and     rR,cnt_sigh ' clears garbled bits

dDIV_ret       ret               

dSQRT          test    flags,#FLGA_Z   wz
       if_z    or      flags,#FLG_ERR_NSQRT
       if_z    jmp     dSQRT_ret
               
               


dSQRT_ret      ret

' Comapres A and B, sets the flags accordingly.
' Two NaNs will give a non equal result

dCMP           test    flags,#FLG_NAN|FLG_INF   wz
       if_nz   mov     rt1,#2   wz, wc
       if_nz   jmp     #dCMP_ret   ' two NaNs or Infs give a diff result

               cmp     rBSgn,rASgn wz, wc
       if_nz   jmp     #dCMP_ret   ' different signs, neg < pos

               cmps    rAExp,rBExp   wz, wc
       if_nz   jmp     #dCMP_ret   ' they are different
               cmp     rA1,rB1   wz, wc
               cmpx    rA,rB   wz, wc
dCMP_ret       ret

' loads A from pointer ptr and unpacks

dLOADA         andn    flags,#FLGA_Z|FLGA_INF|FLGA_NAN
               rdlong  rA,ptr
               add     ptr,#4
               mov     rAExp,rA
               rdlong  rA1,ptr
               mov     rASgn,rA
               and     rASgn,cnt_h8
               add     ptr,#4

               andn    rA,cnt_sexp   wz
       if_z    mov     rA1,rA1   wz
       if_z    or      flags,#FLGA_Z       ' temporal Z flag if significand is zero

               and     rAExp,cnt_exp
               cmp     rAExp,cnt_exp   wc ' checks for NaN or Inf
       if_nc   test    flags,#FLGA_Z   wz
   if_nc_and_z or      flags,#FLGA_INF     ' infinity
  if_nc_and_nz or      flags,#FLGA_NAN     ' Not a number

               shr     rAExp,#20   wz
       if_nz   or      rA,cnt_bit53       ' adds implicit 53 bit if not zero
       if_nz   sub     rAExp,cnt_bias     ' subtract bias if is not zero
       if_nz   andn    flags,#FLGA_Z       ' is not zero anymore
dLOADA_ret     ret

' loads B from pointer ptr and unpacks

dLOADB         andn    flags,#FLGB_Z|FLGB_INF|FLGB_NAN
               rdlong  rB,ptr
               add     ptr,#4
               mov     rBExp,rB
               rdlong  rB1,ptr
               mov     rBSgn,rB
               and     rBSgn,cnt_h8
               add     ptr,#4

               andn    rB,cnt_sexp   wz
       if_z    mov     rB1,rB1   wz
       if_z    or      flags,#FLGB_Z       ' temporal Z flag if significand is zero

               and     rBExp,cnt_exp
               cmp     rBExp,cnt_exp   wc ' checks for NaN or Inf
       if_nc   test    flags,#FLGB_Z   wz
   if_nc_and_z or      flags,#FLGB_INF     ' infinity
  if_nc_and_nz or      flags,#FLGB_NAN     ' Not a number

               shr     rBExp,#20   wz
       if_nz   or      rB,cnt_bit53       ' adds implicit 53 bit if not zero
       if_nz   sub     rBExp,cnt_bias     ' subtract bias if is not zero
       if_nz   andn    flags,#FLGB_Z       ' is not zero anymore
dLOADB_ret     ret

' packs and saves R to ptr, destroys rR, rRExp

dSAVER         andn    rR,cnt_bit53     ' removes imlicit 1 at bit 53
               or      rR,rRSgn
               test    rRExp,rRExp   wz
       if_nz   add     rRExp,cnt_bias   ' if it is zero, keep it zero
               shl     rRExp,#20
               or      rR,rRExp
               wrlong  rR,ptr
               add     ptr,#4
               wrlong  rR1,ptr
               add     ptr,#4
dSAVER_ret     ret

' loads NaN into R
' exp = 0x3ff
' non-zero significand

dLOADRNAN      mov     rRExp,cnt_NaN
               mov     rR,cnt_bit52
               mov     rR1,#0
dLOADRNAN_ret  ret
' loads A into R
dLOADATOR      mov     rR,rA
               mov     rR1,rA1
               mov     rRExp,rAExp
               mov     rRSgn,rASgn
dLOADATOR_ret  ret
' loads B into R
dLOADBTOR      mov     rR,rB
               mov     rR1,rB1
               mov     rRExp,rBExp
               mov     rRSgn,rBSgn
dLOADBTOR_ret  ret

' loads zero into R
dLOADZTOR      mov     rR,#0
               mov     rR1,#0
               mov     rRExp,#0
               mov     rRSgn,#0
dLOADZTOR_ret  ret


' Numbers are unpacked for easier manipulation
' explicit 53ed bit is added


rA             long    $10_0000
rA1            long    0'$5555_5555
rAExp          long    $3ff
rASgn          long    0

rB             long    $10_0000
rB1            long    0'$5555_5555
rBExp          long    $3ff
rBSgn          long    0

rR             long    0
rR1            long    0
rRExp          long    0
rRSgn          long    0

rt1            long    0
rt2            long    0
rt3            long    0
rt4            long    0

rt5            long    0

ptr            long    0
flags          long    0

cnt_h8         long    $8000_0000
cnt_exp        long    $7ff0_0000
cnt_sexp       long    $fff0_0000
cnt_bit54      long    $0020_0000
cnt_bit53      long    $0010_0000
cnt_bit52      long    $0008_0000
cnt_bias       long    $3ff
cnt_NaN        long    $7ff
cnt_f          long    $ffff_ffff
cnt_sigh       long    $1f_ffff