; ============================================================================
; Function: sub_2AD9C
; Address:  0x0002AD9C - 0x0002AE60 (size=196 bytes, chunks=1)
; Callers (1):
;   <- 0x00024CB5 (sub_24BF4) [Code_Near_Call]
; Callees (1):
;   -> 0x0002181A (sub_2181A) [Code_Near_Call]
; ============================================================================

sub_2AD9C:
  ; XREF IN: 0x00024CB5(Code_Near_Call)
  0002AD9C  5066              psh     T2
  0002AD9E  50D5              pshboth XAR5
  0002ADA0  EC1858            btst    @0Ch, T1, TC1
  0002ADA3  22A6              mov     AR2, T2
  0002ADA5  EC01DE            amar    *AR0, XAR5
  0002ADA8  51F5              || pshboth XAR7
  0002ADAA  4EFE              aadd    #-2, SP
  0002ADAC  6D74008A          bcc     loc_2AE3A, !TC1  ; XREF OUT: 0x0002AE3A:loc_2AE3A
  0002ADB0  2261              mov     T2, AC1
  0002ADB2  90D0              mov     XAR5, AC0
  0002ADB4  5010              sftl    AC1, #1
  0002ADB6  2410              add     AC1, AC0
  0002ADB8  900B              mov     AC0, XAR3
  0002ADBA  1407B4            aadd    #7, AR3
  0002ADBD  90B0              mov     XAR3, AC0
  0002ADBF  900F              mov     AC0, XAR7
  0002ADC1  AAE1              mov     *AR7, AR2
  0002ADC3  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002ADC5  AAF3              mov     *AR7(short(#1)), AR2
  0002ADC7  CA02              mov     AR2, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002ADC9  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002ADCC  ECA1AE            amar    *AR5, XAR2
  0002ADCF  3D05              || mov #0, T1
  0002ADD1  6C02181A          call    sub_2181A  ; XREF OUT: 0x0002181A:sub_2181A
  0002ADD5  7600FF98          mov     #0FFh, AR1
  0002ADD9  124C90            cmp     T0 != AR1, TC1
  0002ADDC  04643F            bcc     loc_2AE1E, TC1  ; XREF OUT: 0x0002AE1E:loc_2AE1E
  0002ADDF  760080A8          mov     #80h, AR2
  0002ADE3  A9B9              mov     *AR5(short(#4)), AR1
  0002ADE5  1294A0            cmp     AR1 < AR2, TC1
  0002ADE8  04641E            bcc     loc_2AE09, TC1  ; XREF OUT: 0x0002AE09:loc_2AE09
  0002ADEB  AAB7              mov     *AR5(short(#3)), AR2
  0002ADED  043A19            bcc     loc_2AE09, AR2 <= #0  ; XREF OUT: 0x0002AE09:loc_2AE09
  0002ADF0  ECA1BE            amar    *AR5, XAR3
  0002ADF3  1460B0            aadd    T2, AR3
  0002ADF6  1405B4            aadd    #5, AR3
  0002ADF9  C961              mov     AR1, *AR3
  0002ADFB  F7B7FFFF          add     #-1, *AR5(short(#3))
  0002ADFF  FBF3B001          mov     #-4FFFh, *AR7(short(#1))
  0002AE03  FBE1B001          mov     #-4FFFh, *AR7
  0002AE07  4A2B              b       loc_2AE34  ; XREF OUT: 0x0002AE34:loc_2AE34
loc_2AE09:
  ; XREF IN: 0x0002ADE8(Code_Near_Jump), 0x0002ADED(Code_Near_Jump)
  0002AE09  ECA1BE            amar    *AR5, XAR3
  0002AE0C  1460B0            aadd    T2, AR3
  0002AE0F  1405B4            aadd    #5, AR3
  0002AE12  FB6100FF          mov     #0FFh, *AR3
  0002AE16  E6E100            mov     #0, *AR7
  0002AE19  E6F300            mov     #0, *AR7(short(#1))
  0002AE1C  4A16              b       loc_2AE34  ; XREF OUT: 0x0002AE34:loc_2AE34
loc_2AE1E:
  ; XREF IN: 0x0002ADDC(Code_Near_Jump)
  0002AE1E  ECA1BE            amar    *AR5, XAR3
  0002AE21  1460B0            aadd    T2, AR3
  0002AE24  8A00              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002AE26  B91C05            || aadd #5, AR3
  0002AE29  C461              mov     T0, *AR3
  0002AE2B  C9E1              mov     AR1, *AR7
  0002AE2D  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0002AE2F  C9F3              mov     AR1, *AR7(short(#1))
  0002AE31  E6B700            mov     #0, *AR5(short(#3))
loc_2AE34:
  ; XREF IN: 0x0002AE07(Code_Near_Jump), 0x0002AE1C(Code_Near_Jump)
  0002AE34  A961              mov     *AR3, AR1
  0002AE36  C9B9              mov     AR1, *AR5(short(#4))
  0002AE38  4A1C              b       loc_2AE56  ; XREF OUT: 0x0002AE56:loc_2AE56
loc_2AE3A:
  ; XREF IN: 0x0002ADAC(Code_Near_Jump)
  0002AE3A  2261              mov     T2, AC1
  0002AE3C  90D0              mov     XAR5, AC0
  0002AE3E  5010              sftl    AC1, #1
  0002AE40  ECA1BE            amar    *AR5, XAR3
  0002AE43  2510              || add AC1, AC0
  0002AE45  900D              mov     AC0, XAR5
  0002AE47  1460B0            aadd    T2, AR3
  0002AE4A  FB7B00FF          mov     #0FFh, *AR3(short(#5))
  0002AE4E  E6AD000008        mov     #0, *AR5(#8)
  0002AE53  E6BF00            mov     #0, *AR5(short(#7))
loc_2AE56:
  ; XREF IN: 0x0002AE38(Code_Near_Jump)
  0002AE56  4E02              aadd    #2, SP
  0002AE58  50F4              popboth XAR7
  0002AE5A  50D4              popboth XAR5
  0002AE5C  5062              pop     T2
  0002AE5E  4804              ret
