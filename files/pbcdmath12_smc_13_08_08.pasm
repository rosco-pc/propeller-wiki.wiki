.section COG cog0
'
' BCD floating point library for the Parallax Propeller
' (c) 2008 Pacito.Sys
'
' Version of Aug 13th, 2008. 
'
' Distributed under the terms of the LGPL v2
'
' Version with self-modifying code for mADD/mSUB
'
' Format (HUB memory)
'
'   7                           0
' +---+---+---+---+---+---+---+---+ 
' | S |MSD  A   9   8   7   6   5 |  8 nibbles, 1 long
' +---+---+---+---+---+---+---+---+
'   7                           0
' +---+---+---+---+---+---+---+---+
' | 4 | 3 | 2 | 1 |LSD| E2| E1| E0|  8 nibbles 1 long
' +---+---+---+---+---+---+---+---+
'
' S : sign nibble
'
' MSD-LSD : 12 digit Significand
' 
' E2..E0  : Exponent two's complement
'
'      sign exponent
'

' ****
' ****
' **** EQUATES
' ****
' ****

ERR_DIV0 = 1
ERR_DIV00 = 2

' **** 
' **** 
' **** Kernel callable functions
' **** 
' **** 



		call	#kkBCDDIV
		call	#TOASCIIQDR
		call	#RTOINT
kkBCDSUB        xor     rBSgn,cnt_SMASK	' I love long routines ;-)
kkBCDADD        mov     rt1,rASgn
                xor     rt1,rBSgn
                test    rt1,cnt_SMASK wz
        if_nz   jmp     #kkSUB
' falls to ADD15
' ******************************************
' ***
' *** addition of two bcd unpacked numbers rR = rA + rB

kkADD           mov     rt1,rAExp
                subs    rt1,rBExp wz
                abs     rt2,rt1
        if_z    jmp     #kkADD_20		' adds, no shift
                cmp     rt1,#16 wc
        if_c    jmp     #kkADD_5		' shifts B
                cmp     rt2,#16 wc
        if_c    jmp     #kkADD_10

                cmp     rt1,#16 wc
        if_c    call    #LOADBTOR
        if_nc   call    #LOADATOR
                jmp     #kkADD_ret

kkADD_5         call    #kkmSHRB15
                djnz    rt2,#kkADD_5
                mov     rRExp,rAExp          ' exponent of A
                jmp     #kkADD_20

kkADD_10        call    #kkmSHRA15
                djnz    rt2,#kkADD_10
                mov     rRExp,rBExp	' exponent of B
kkADD_20        movs    kkmADD8_1,#rA1
                movs    kkmADD8_2,#rB1
                call    #kkmADDSM
                mov     rR1,rt6
                mov     rR,rt5
                and     rt5,cnt_MSD  wz
        if_nz   call    #kkmSHRR15
        if_nz   add     rRExp,#1
                mov     rRSgn,rASgn	' sets sign from A
                jmp     #kkADD_ret

' ********************************************
' ***
' *** Substraction
' ***


kkSUB           mov     rt1,rAExp
                subs    rt1,rBExp wz
                movs    kkmSUB8_1,#rB1
                movs    kkmSUB8_2,#rA1         ' prepares for R=B-A
                abs     rt2,rt1
        if_z    jmp     #kkSUB_15	' adds, no shift
                cmp     rt1,#16 wc
        if_c    jmp     #kkSUB_10	' shifts B
                cmp     rt2,#16 wc
        if_c    jmp     #kkSUB_5
                cmp     rt1,#16 wc
        if_c    call    #LOADBTOR
        if_nc   call    #LOADATOR
                jmp     #kkSUB_ret

' B is bigger than A, we shift A and perform R=B-A
kkSUB_5         call    #kkmSHRA15
                djnz    rt2,#kkSUB_5
                jmp     #kkSUB_20

' exponents are equal, so check significand 
kkSUB_15        call    #kkmCMP15
        if_c    jmp     #kkSUB_20          ' sig(A)<sig(B)
                jmp     #kkSUB_17
' A is bigger than B
kkSUB_10        call    #kkmSHRB15
                djnz    rt2,#kkSUB_10
kkSUB_17        movs    kkmSUB8_1,#rA1
                movs    kkmSUB8_2,#rB1
kkSUB_20
                mov     rRSgn,rASgn	' transfers sign
                mov     rRExp,rAExp
                call    #kkmSUBSM
                mov     rR1,rt6
                mov     rR,rt5

kkSUB_25        and     rt5,cnt_D12 wz
        if_nz   jmp     #kkSUB_ret
                sub     rRExp,#1
                call    #kkmSHLR15
                call    #kkmCMPRZ	' tests for zero
        if_nz   jmp     #kkSUB_25
                call    #LOADZTOR
kkSUB_30
kkADD_ret
kkBCDSUB_ret
kkBCDADD_ret		
kkSUB_ret       ret


' ********************************************************
' ****
' **** Multiplication R=A*B

kkBCDMUL		mov	rRExp,rAExp
		adds	rRExp,rBExp
' ** do not forget check for overflow ;-)

		mov	rR,#0		' result significand
		mov	rR1,#0
		test	rB1,rB1 wz
	if_nz	call	#kkmMUL8		' avoid 8 zeroes if necessary
kkBCDMUL_5	mov	rB1,rB
		call	#kkmMUL8

		call	#kkmSHLR15
		mov	rt1,rR
		and	rt1,cnt_D12 wz
	if_nz	add	rRExp,#1		' increments exponent
	if_z	call	#kkmSHLR15	' normalizes significand

		mov	rRSgn,rASgn
		xor	rRSgn,rBSgn
kkBCDMUL15_ret	ret


' ********************************************************
' ****
' ****
' **** Division R = A / B
' ****


kkBCDDIV        call     #kkmCMPBZ 
        if_z    mov      rerr,#ERR_DIV0
        if_z    jmp      #kkBCDDIV_ret
                call     #kkmCMPAZ
        if_z    mov      rerr,#ERR_DIV00
        if_z    jmp      #kkBCDDIV_ret
' real division, exponent and sign
                mov      rR,#0
                mov      rR1,#0
                mov      rRExp,rAExp
                subs     rRExp,rBExp
                mov      rRSgn,rASgn
                xor      rASgn,rBSgn
                mov      rt7,#12	' number of digits
                call     #kkmCMP15		' compares A with B
        if_c    call     #kkmSHLA15
        if_c    subs     rRExp,#1		' decrements exponent if A<B

kkBCDDIV_20     call     #kkmCMP15
        if_c    jmp      #kkBCDDIV_30
                movs     kkmSUB8_1,#rA1
                movs     kkmSUB8_2,#rB1
                call     #kkmSUB8
                mov      rA1,rt5
                movs     kkmSUB8_1,#rA
                movs     kkmSUB8_2,#rB
                call     #kkmSUB8C
                mov      rA,rt5
        if_nc   add      rR1,#1		' increments count
                jmp      #kkBCDDIV_20	

kkBCDDIV_30     call     #kkmSHLA15		' if borrow, shift left
                call     #kkmSHLR15		' shift for next digit
                djnz     rt7,#kkBCDDIV_20
                call     #kkmSHLR15
                call     #kkmSHLR15		' adjusts result
kkBCDDIV_ret    ret



' ********************************************************
' ********************************************************
' ****
' ****
' ****  Significand functions

' Adds two 8 digit longs
' carry is used in negative logic !

kkmADD8         mov     rcarry,#1   wc ' clears carry
                mov     rmsk1,#$f
kkmADD8C        mov     rt5,#0
                mov     rsh1,#10

kkmADD8_1       mov     rt3,rt1        ' 
                and     rt3,rmsk1
	
kkmADD8_2       mov     rt4,rt2
                and     rt4,rmsk1
	
         if_c   add     rt4,rcarry
                add     rt3,rt4   wc
         if_c   add     rt3,cnt_SIX          ' adds to convert to decimal if rightmost digit

kkmADD8_5 if_nc  cmpsub  rt3,rsh1   wc
                or      rt5,rt3
                rol     rcarry,#4 ' magic
                rol     rmsk1,#4
                shl     rsh1,#4   wz
         if_nz  jmp     #kkmADD8_1
kkmADD8C_ret
kkmADD8_ret     ret

' Subs two 8 digit longs

kkmSUB8         mov     rcarry,#1   wc ' clrs carry flag
                mov     rmsk1,#$f
kkmSUB8C        mov     rt5,#0
                mov     rsh1,#10
kkmSUB8_1       mov     rt3,rt1
                and     rt3,rmsk1
kkmSUB8_2       mov     rt4,rt2
                and     rt4,rmsk1		
       if_c     add     rt4,rcarry
                sub     rt3,rt4   wc

       if_c     add     rt3,rsh1
                or      rt5,rt3
                rol     rcarry,#4 ' magic
                rol     rmsk1,#4
                shl     rsh1,#4   wz
       if_nz    jmp     #kkmSUB8_1
kkmSUB8C_ret
kkmSUB8_ret     ret

'
' multiplies A*rB1
'
' uses rt1, rt2, rt5, rt6, rcnt1, rp, rB1, rR, rR1
' 
' clogged by mADD8 rt3, rt4, rt5, rcarry, rmsk1, rsh1
' clogged by mSHRR15 rt5, rR, rR1

kkmMUL8		mov	rt7,#8
		
kkmMUL8_5	mov	rcnt1,rB1
		and	rcnt1,#$f wz
		mov	rt6,#0
	if_z	jmp	#kkmMUL8_15

kkmMUL8_10	movs	kkmADD8_1,#rA1
		movs	kkmADD8_2,#rR1
		call	#kkmADD8
		mov	rR1,rt5
		movs	kkmADD8_1,#rA
		movs	kkmADD8_2,#rR
		call	#kkmADD8C
		mov	rR,rt5
	if_c	add	rt6,#1		' carry counter
		djnz	rcnt1,#kkmMUL8_10

kkmMUL8_15	mov	rt5,#4 	
kkmMUL8_20	shr	rR,#1 wc
		rcr	rR1,#1
		djnz	rt5,#kkmMUL8_20
		ror	rt6,#4		' convert to MSD
		or	rR,rt6		' sets new carry digit
		shr	rB1,#4
		djnz	rt7,#kkmMUL8_5
kkmMUL8_ret	ret


' shifts A left one digit
kkmSHLA15       mov     rt5,rA1
                shl     rA1,#4
                shl     rA,#4
                shr     rt5,#28
                or      rA,rt5
kkmSHLA15_ret   ret

' shifts A right one digit
kkmSHRA15       mov     rt5,rA
                shr     rA,#4
                shl     rt5,#28
                shr     rA1,#4
                or      rA1,rt5
kkmSHRA15_ret   ret

' shifts B left one digit
kkmSHLB15       mov	rt5,rB1
                shl      rB1,#4
                shl      rB,#4
                shr      rt5,#28
                or       rB,rt5
kkmSHLB15_ret   ret

' shifts B right one digit
kkmSHRB15       mov	rt5,rB
                shr	rB,#4
                shl	rt5,#28
                shr	rB1,#4
                or	rB1,rt5
kkmSHRB15_ret   ret

' shifts B left one digit
kkmSHLR15		mov	rt5,rR1
		shl      rR1,#4
                  shl      rR,#4
                  shr      rt5,#28
		or       rR,rt5
kkmSHLR15_ret	ret

' shifts R right one digit
kkmSHRR15		mov	rt5,rR
		shr	rR,#4
		shl	rt5,#28
		shr	rR1,#4
		or	rR1,rt5
kkmSHRR15_ret	ret

kkmCMP15        cmp     rA,rB   wc wz
        if_z    cmp     rA1,rB1   wc wz
kkmCMP15_ret    ret

kkmCMPRZ	       test    rR,rR   wz
        if_z    test    rR1,rR1   wz
kkmCMPRZ_ret    ret

' checks if A or B are zero
kkmCMPAZ        test    rA,rA   wz
        if_z    test    rA1,rA1   wz
kkmCMPAZ_ret    ret

kkmCMPBZ        test    rB,rB   wz
        if_z    test    rB1,rB1   wz
kkmCMPBZ_ret    ret

' ********************************************************
' ********************************************************
' ****
' **** Whole number functions

' loads A to R
LOADATOR		mov	rR,rA
		mov	rR1,rA1
		mov	rRExp,rAExp
		mov	rRSgn,rBSgn
LOADATOR_ret	ret

' loads B to R
LOADBTOR		mov	rR,rB
		mov	rR1,rB1
		mov	rRExp,rBExp
		mov	rRSgn,rBSgn
LOADBTOR_ret	ret
' loads zero to R
LOADZTOR		mov	rR,#0
		mov	rR1,#0
		mov	rRExp,#0
		mov	rRSgn,#0
LOADZTOR_ret	ret
' Loads A as BCD12
LOADA		rdlong	rA,ptr1		' reads first long
		add	ptr1,#4
		mov	rASgn,rA
		rdlong	rA1,ptr1		' reads 2nd long
		and	rASgn,cnt_SMASK
		andn	rA,cnt_SMASK
		mov	rAExp,rA1
		shl	rAExp,#20	' exponent is signed
		sar	rAExp,#20
		and	rA1,cnt_2LMASK
LOADA_ret	ret
' Loads B as BCD12
LOADB		rdlong	rB,ptr1		' reads first long
		add	ptr1,#4
		mov	rBSgn,rB
		rdlong	rB1,ptr1		' reads 2nd long
		and	rBSgn,cnt_SMASK
		andn	rB,cnt_SMASK
		mov	rBExp,rB1
		shl	rBExp,#20	' exponent is signed
		sar	rBExp,#20
		and	rB1,cnt_2LMASK
LOADB_ret	ret
' saves R as a BCD12
SAVER		mov	rt1,rR
		or	rt1,rRSgn
		mov	rt2,rRExp
		andn	rt2,cnt_2LMASK
		mov	rt3,rR1
		and	rt3,cnt_2LMASK
		wrlong	rt1,ptr1
		or	rt2,rt3
		add	ptr1,#4
		wrlong	rt2,ptr1
SAVER_ret	ret

' multiplies rt1*10, uses rt2
MUL10		mov	rt2,rt1
		shl	rt2,#3
		add	rt2,rt1
		add	rt1,rt2
MUL10_ret	ret

' converts R to integer (ignores sign)
' limit is 1.0e9
RTOINT		mov	rt1,#0		' clears result
		mov	rRExp,rRExp   wc	' tests for < 0
	if_c	jmp	#RTOINT_ret
		cmp	rRExp,#9   wc
	if_nc	sub	rt1,#1		' overflow
	if_nc	jmp	#RTOINT_ret

		call	#kkmSHLR15	' will use up to 8 digits
		mov	rt3,rRExp
		add	rt3,#1
RTOINT_5		call	#MUL10
		rol	rR,#4
		mov	rt4,rR
		and	rt4,#$f
		add	rt1,rt4
		djnz	rt3,#RTOINT_5
RTOINT_ret	ret

' Converts a number in the 10000 to 99999 range to ascii
' Number is in r, sign and decimals are unimportant
' ptr1 is destination
'
TOASCIIQD	mov	rRExp,rRExp   wc 	'checks for negative exponent,
	if_c	mov	rt1,#48
	if_c	call	#EMITASCII
	if_c	jmp	#TOASCIIQD_40
' number may be in range
		cmp	rRExp,#5   wc
	if_nc	mov	rt1,#69		' E signals error
	if_nc	call	#EMITASCII
	if_nc	jmp	#TOASCIIQD_40
' number is in range
		mov	rt2,rRExp
		add	rt2,#1
		mov	rt3,rR		' working significant
TOASCIIQD_10	mov	rt1,rt3
		shr	rt1,#24
		and	rt1,#15
		add	rt1,#48		' converts digit to ASCII
		call	#EMITASCII
		shl	rt3,#4
		djnz	rt2,#TOASCIIQD_10

TOASCIIQD_40	mov	rt1,#0
		call	#EMITASCII
TOASCIIQD_ret	ret

' Converts a number in the 10000 to 99999 range to ascii
' Number is in r, sign is unimportant. Rounding is performed if the number is >= 1
' ptr1 is destination
'
TOASCIIQDR	mov	rRExp,rRExp   wc 	'checks for negative exponent,
	if_c	mov	rt1,#48
	if_c	call	#EMITASCII
	if_c	jmp	#TOASCIIQDR_40
' number may be in range
		cmp	rRExp,#5   wc
TOASCIIQDR_5
	if_nc	mov	rt1,#69		' E signals error
	if_nc	call	#EMITASCII
	if_nc	jmp	#TOASCIIQDR_40
' number is in range, adds rounding factor
		movs	kkmADD8_1,rR
		mov	rt2,#5		' rounding argument
		mov	rt3,#5
		sub	rt3,rRExp
		shl	rt3,#2
		shl	rt2,rt3		' adjust rounding digit
		movs	kkmADD8_2,rt2
		call	#kkmADD8
		mov	rt2,rRExp
		test	rt5,cnt_MSD   wz
	if_nz	add	rt2,#1		' increments exponent if overflow
	if_nz	shr	rt5,#4		' shifts working significant one to the right
		cmp	rt2,#5	wc
	if_nc	jmp	#TOASCIIQDR_5
		add	rt2,#1
TOASCIIQDR_10	mov	rt1,rt5
		shr	rt1,#24
		and	rt1,#15
		add	rt1,#48		' converts digit to ASCII
		call	#EMITASCII
		shl	rt5,#4
		djnz	rt2,#TOASCIIQDR_10

TOASCIIQDR_40	mov	rt1,#0
		call	#EMITASCII
TOASCIIQDR_ret	ret

' writes an ascii to HUB and increments pointer
' rt1 is the byte to write
' ptr1 is the pointer

EMITASCII	wrbyte	rt1,ptr1
		add	ptr1,#1
EMITASCII_ret	ret

' Converts a null terminated string pointer by ptr1 in a BCD12 number in A
'
'  Spaces preceding the first valid character should be ignored. No spaces are allowed in between.
'  The only valid characters are digits 0 to 9, signs + and -, the period . and the letter e.
'  An optional significant sign, it should be the first valid character if present.
'  The next valid symbol is either a digit or the period.
'  A number of digits (any digit present beyond 12 will be chopped but they may add to the exponent 
'  if the number has an exponent greater than 12), if only a period was present a minimum of one digit
'  must be present.
'  An exponent composed of three parts, the letter e to indicate it, an optional sign + or - and a 
'  minimum of 1 digit to a maximum of three digits.



ASCIITOBCD	


ASCIITOBCD_ret  ret



' Calculates the square root of the argument in A
' As it is, it takes:
'
' Input    cycles  cycles result
'      .78 158344  111192   0.883176086632
'     1.0    7012    6564   1.0
'     2.0  107940   76332   1.41421356237
'     5.0  169028  118560   2.23606797749
'    50.0  142408  100176   7.07106781186
'   100.0    7012    6564  10.0
'  1000.0  129128   90996   31.6227766016
' 1.3e+51  134440   94668   3.60555127546e+25

ERR_SQRN = 3

kkBCDSQR        call    #kkmCMPAZ
        if_z    call    #LOADZTOR
        if_z    jmp     #kkBCDSQR_ret       ' argument is zero

                cmp     rASgn,#0   wz
        if_nz   mov     rerr,#ERR_SQRN      ' argument is negative
        if_nz   jmp     #kkBCDSQR_ret
    
                movs    kkmADD8_1,#rA1
                movs    kkmADD8_2,#rA1        ' B+B
                call    #kkmADDSM
                mov     rB1,rt6
                mov     rB,rt5              ' B=A+A
                movs    kkmADD8_1,#rB1
                movs    kkmADD8_2,#rB1        ' B=4*A
                call    #kkmADDSM
                mov     rB1,rt6
                mov     rB,rt5
                movs    kkmADD8_1,#rB1
                movs    kkmADD8_2,#rA1        ' A=A+B
                call    #kkmADDSM             ' A=5*A
                mov     rA1,rt6
                mov     rA,rt5

                mov     rRExp,rAExp
                test    rAExp,#1   wz
        if_z    call    #kkmSHRA15            ' shift right if exponent was even
                
                mov     rR,cnt_FIVE
                mov     rR1,#0              ' rt6:rt7 is used to calculate the digits
                mov     rB,cnt_ONE
                mov     rB1,#0              ' we initialize constant
                mov     rt7,#12             ' 12 digits
kkBCDSQR_10     call    #kkmSHRRP
kkBCDSQR_17     cmp     rA,rR   wz wc
        if_z    cmp     rA1,rR1   wz wc

        if_c    jmp     #kkBCDSQR_20
' subtracts result
                movs    kkmSUB8_1,#rA1
                movs    kkmSUB8_2,#rR1
                call    #kkmSUBSM
                mov     rA1,rt6
                mov     rA,rt5
' adds one to result
                movs    kkmADD8_1,#rR1
                movs    kkmADD8_2,#rB1
                call    #kkmADDSM
                mov     rR1,rt6
                mov     rR,rt5
                jmp     #kkBCDSQR_17

kkBCDSQR_20     call    #kkmSHLA15              ' shifts left remainder
                call    #kkmSHRB15              ' shift right constant
kkBCDSQR_25     djnz    rt7,#kkBCDSQR_10

kkBCDSQR_ret    ret

' Adds two numbers
kkmADDSM        call    #kkmADD8
                mov     rt6,rt5
                sub     kkmADD8_1,#1
                sub     kkmADD8_2,#1
                call    #kkmADD8C
kkmADDSM_ret    ret

kkmSUBSM        call    #kkmSUB8
                mov     rt6,rt5
                sub     kkmSUB8_1,#1
                sub     kkmSUB8_2,#1
                call    #kkmSUB8C
kkmSUBSM_ret    ret

' Rotate right with mask in rt7
kkmSHRRP        mov     rt4,cnt_ff            ' 0xffff_ffff
                mov     rt3,rt7               ' shift count
                cmpsub  rt3,#5   wc wr
                shl     rt3,#2
                shl     rt4,rt3               ' prepares mask
        if_c    jmp     #kkmSHRRP_20            ' we will see

                mov     rt2,rR1
                andn    rt2,rt4
                shr     rt2,#4
                and     rR1,rt4
                or      rR1,rt2
                jmp     #kkmSHRRP_ret

kkmSHRRP_20     shr     rR1,#4
                mov     rt2,rR
                shl     rt2,#28
                or      rR1,rt2               ' lower long ready
                mov     rt2,rR
                andn    rt2,rt4               ' right half of high word ready
                shr     rt2,#4
                and     rR,rt4
                or      rR,rt2
kkmSHRRP_ret    ret

' *****************************************************
' ***
' registers 
' rX Significand 15 digits + guard (leftmost digit)
' rxExp exponent, in twos complement 
' rxSign is Sign (MSB)

ptr1		long 0

rA		long $05050300
rA1		long $00000000
rAExp		long 0'51'ffffffff
rASgn		long 0

rB		long $03840000
rB1		long $99000000
rBExp		long $3
rBSgn		long $0000_0000

rR		long 0
rR1		long 0
rRExp		long 0
rRSgn		long 0
' temporals
rt1		long 0
rt2		long 0
rt3		long 0
rt4		long 0
rt5		long 0
rt6		long 0
rt7		long 0
rcarry		long 0
rcnt1		long 0
rmsk1		long 0
rsh1		long 0
rerr              long 0

cnt_SMASK	long	$8000_0000	' sign mask
cnt_MSD   	long	$f000_0000
cnt_D12   	long	$0f00_0000
cnt_ONE		long	$0100_0000
cnt_2LMASK	long	$ffff_f000
cnt_FIVE          long     $0500_0000
cnt_ff            long     $ffff_ffff
cnt_SIX           long     $6000_0000	

' (c) 2008 Pacito.Sys