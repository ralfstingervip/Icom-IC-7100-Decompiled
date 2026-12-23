; ============================================================================
; Function: sub_28B54
; Address:  0x00028B54 - 0x00028C0C (size=184 bytes, chunks=1)
; Callers (1):
;   <- 0x00028E05 (sub_28DF5) [Code_Near_Call]
; Callees (3):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x00028B1C (sub_28B1C) [Code_Near_Call]
;   -> 0x0002A9F6 (sub_2A9F6) [Code_Near_Call]
; ============================================================================

sub_28B54:
  ; XREF IN: 0x00028E05(Code_Near_Call)
  00028B54  5066              psh     T2
  00028B56  50D5              pshboth XAR5
  00028B58  50E5              pshboth XAR6
  00028B5A  EC41DE            amar    *AR2, XAR5
  00028B5D  51F5              || pshboth XAR7
  00028B5F  4EFF              aadd    #-1, SP
  00028B61  EC21EE            amar    *AR1, XAR6
  00028B64  A4B3              mov     *AR5(short(#1)), T0
  00028B66  2346              || mov T0, T2
  00028B68  EC01FE            amar    *AR0, XAR7
  00028B6B  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  00028B6F  040457            bcc     loc_28BC9, T0 == #0  ; XREF OUT: 0x00028BC9:loc_28BC9
  00028B72  3C2A              mov     #2, AR2
  00028B74  7C000194          sub     #1, T0, AR1
  00028B78  12A894            cmpu    AR2 >= AR1, TC1
  00028B7B  047479            bcc     loc_28BF7, !TC1  ; XREF OUT: 0x00028BF7:loc_28BF7
  00028B7E  AAB3              mov     *AR5(short(#1)), AR2
  00028B80  7A00000A          mov     #0 << #16, AC0
  00028B84  23A1              || mov AR2, AC1
  00028B86  7EC86700          or      #0C867h, AC0, AC0
  00028B8A  5010              sftl    AC1, #1
  00028B8C  2410              add     AC1, AC0
  00028B8E  900B              mov     AC0, XAR3
  00028B90  A961              mov     *AR3, AR1
  00028B92  4219              sub     #1, AR1
  00028B94  CAE1              mov     AR2, *AR7
  00028B96  1490D0            aadd    AR1, AR5
  00028B99  9E06              || xcc T2 == #0
  00028B9B  9606              xcc     T2 == #0
  00028B9D  A4AD0008          mov     *AR5(#8), T0
  00028BA1  040611            bcc     loc_28BB5, T2 == #0  ; XREF OUT: 0x00028BB5:loc_28BB5
  00028BA4  ECA1BE            amar    *AR5, XAR3
  00028BA7  A5AD0042          mov     *AR5(#42h), T1
  00028BAB  1490B0            aadd    AR1, AR3
  00028BAE  A46D0008          mov     *AR3(#8), T0
  00028BB2  08FF67            call    sub_28B1C  ; XREF OUT: 0x00028B1C:sub_28B1C
loc_28BB5:
  ; XREF IN: 0x00028BA1(Code_Near_Jump)
  00028BB5  7A08000A          mov     #800h << #16, AC0
  00028BB9  5341              || mov T0, hi(AC1)
  00028BBB  2410              add     AC1, AC0
loc_28BBD:
  ; XREF IN: 0x00028BDF(Code_Near_Jump), 0x00028BF3(Code_Near_Jump)
  00028BBD  4404              mov     hi(AC0), T0
  00028BBF  6C02A9F6          call    sub_2A9F6  ; XREF OUT: 0x0002A9F6:sub_2A9F6
  00028BC3  C4C1              mov     T0, *AR6
  00028BC5  4A37              b       loc_28C00  ; XREF OUT: 0x00028C00:loc_28C00
  00028BC7  3D14              || mov #1, T0
loc_28BC9:
  ; XREF IN: 0x00028B6F(Code_Near_Jump)
  00028BC9  A9B3              mov     *AR5(short(#1)), AR1
  00028BCB  C9E1              mov     AR1, *AR7
  00028BCD  A0B3              mov     *AR5(short(#1)), AC0
  00028BCF  10053C            sfts    AC0, #-4
  00028BD2  2209              mov     AC0, AR1
  00028BD4  1490D0            aadd    AR1, AR5
  00028BD7  9E06              || xcc T2 == #0
  00028BD9  9606              xcc     T2 == #0
  00028BDB  B0AD0008          mov     *AR5(#8) << #16, AC0
  00028BDF  0406DB            bcc     loc_28BBD, T2 == #0  ; XREF OUT: 0x00028BBD:loc_28BBD
  00028BE2  ECA1BE            amar    *AR5, XAR3
  00028BE5  A5AD0042          mov     *AR5(#42h), T1
  00028BE9  1490B0            aadd    AR1, AR3
  00028BEC  A46D0008          mov     *AR3(#8), T0
  00028BF0  08FF29            call    sub_28B1C  ; XREF OUT: 0x00028B1C:sub_28B1C
  00028BF3  4A46              b       loc_28BBD  ; XREF OUT: 0x00028BBD:loc_28BBD
  00028BF5  5340              || mov T0, hi(AC0)
loc_28BF7:
  ; XREF IN: 0x00028B7B(Code_Near_Jump)
  00028BF7  FBE100FF          mov     #0FFh, *AR7
  00028BFB  3C04              mov     #0, T0
  00028BFD  E6C1A6            mov     #-5Ah, *AR6
loc_28C00:
  ; XREF IN: 0x00028BC5(Code_Near_Jump)
  00028C00  4E01              aadd    #1, SP
  00028C02  50F4              popboth XAR7
  00028C04  50E4              popboth XAR6
  00028C06  50D4              popboth XAR5
  00028C08  5062              pop     T2
  00028C0A  4804              ret
