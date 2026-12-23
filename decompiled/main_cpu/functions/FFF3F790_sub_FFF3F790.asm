; ============================================================================
; Function: sub_FFF3F790
; Address:  0xFFF3F790 - 0xFFF3F8B9 (size=297 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC30 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (13):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
;   -> 0xFFF2997A (sub_FFF2997A) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Call]
; ============================================================================

sub_FFF3F790:
  ; XREF IN: 0xFFF1BC30(Code_Near_Call)
  FFF3F790  6E67              pushm   r6-r7
  FFF3F792  FB72FAD90000      mov.l   #byte_D9FA, r7  ; XREF OUT: 0x0000D9FA:byte_D9FA
  FFF3F798  5875              movu.b  [r7], r5
  FFF3F79A  6105              cmp     #0, r5
  FFF3F79C  3A1A01            beq.w   loc_FFF3F8B6  ; XREF OUT: 0xFFF3F8B6:loc_FFF3F8B6
  FFF3F79F  050B3E00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF3F7A3  6101              cmp     #0, r1
  FFF3F7A5  15                beq.s   loc_FFF3F7AA  ; XREF OUT: 0xFFF3F7AA:loc_FFF3F7AA
  FFF3F7A6  050F3E00          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
loc_FFF3F7AA:
  ; XREF IN: 0xFFF3F7A5(Code_Near_Jump)
  FFF3F7AA  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF3F7B0  3C4300            mov.b   #0, 3[r4]
  FFF3F7B3  05F570FF          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF3F7B7  05D4A9FF          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF3F7BB  FB4233BF0000      mov.l   #byte_BF33, r4  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF3F7C1  5845              movu.b  [r4], r5
  FFF3F7C3  6105              cmp     #0, r5
  FFF3F7C5  2010              beq.b   loc_FFF3F7D5  ; XREF OUT: 0xFFF3F7D5:loc_FFF3F7D5
  FFF3F7C7  6601              mov.l   #0, r1
  FFF3F7C9  FB42F5C00000      mov.l   #byte_C0F5, r4  ; XREF OUT: 0x0000C0F5:byte_C0F5
  FFF3F7CF  E341              mov.l   r1, [r4]
  FFF3F7D1  392AF8            bsr.w   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF3F7D4  0F                bra.s   loc_FFF3F7DB  ; XREF OUT: 0xFFF3F7DB:loc_FFF3F7DB
loc_FFF3F7D5:
  ; XREF IN: 0xFFF3F7C5(Code_Near_Jump)
  FFF3F7D5  6601              mov.l   #0, r1
  FFF3F7D7  0516C9FF          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3F7DB:
  ; XREF IN: 0xFFF3F7D4(Code_Near_Jump)
  FFF3F7DB  FB22D3CBF9FF      mov.l   #unk_FFF9CBD3, r2  ; XREF OUT: 0xFFF9CBD3:unk_FFF9CBD3
  FFF3F7E1  FB12BED30000      mov.l   #byte_D3BE, r1  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3F7E7  754349            mov.l   #49h, r3 ; 'I'
  FFF3F7EA  7F8F              smovf
  FFF3F7EC  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3F7F2  EC61              mov.l   [r6], r1
  FFF3F7F4  39E1FC            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3F7F7  050CA4FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3F7FB  71650A            add     #0Ah, r6, r5
  FFF3F7FE  E351              mov.l   r1, [r5]
  FFF3F800  AA69              mov.l   24h[r6], r1
  FFF3F802  39D3FC            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3F805  05FEA3FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3F809  71652E            add     #2Eh, r6, r5 ; '.'
  FFF3F80C  E351              mov.l   r1, [r5]
  FFF3F80E  FB12A3BD0000      mov.l   #byte_BDA3, r1  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3F814  0566A1FE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3F818  FB12AFBD0000      mov.l   #byte_BDAF, r1  ; XREF OUT: 0x0000BDAF:byte_BDAF
  FFF3F81E  055CA1FE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3F822  FB1209D40000      mov.l   #byte_D409, r1  ; XREF OUT: 0x0000D409:byte_D409
  FFF3F828  FB221CCCF9FF      mov.l   #unk_FFF9CC1C, r2  ; XREF OUT: 0xFFF9CC1C:unk_FFF9CC1C
  FFF3F82E  FB3207D40000      mov.l   #byte_D407, r3  ; XREF OUT: 0x0000D407:byte_D407
  FFF3F834  5814              movu.b  [r1], r4
  FFF3F836  B01D              movu.b  1[r1], r5
  FFF3F838  E023              mov.l   [r2], [r3]
  FFF3F83A  C314              mov.b   r4, [r1]
  FFF3F83C  801D              mov.b   r5, 1[r1]
  FFF3F83E  FB22D3CBF9FF      mov.l   #unk_FFF9CBD3, r2  ; XREF OUT: 0xFFF9CBD3:unk_FFF9CBD3
  FFF3F844  FB120BD40000      mov.l   #byte_D40B, r1  ; XREF OUT: 0x0000D40B:byte_D40B
  FFF3F84A  754349            mov.l   #49h, r3 ; 'I'
  FFF3F84D  7F8F              smovf
  FFF3F84F  FB620CD40000      mov.l   #byte_D40C, r6  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF3F855  EC61              mov.l   [r6], r1
  FFF3F857  397EFC            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3F85A  05A9A3FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3F85E  71650A            add     #0Ah, r6, r5
  FFF3F861  E351              mov.l   r1, [r5]
  FFF3F863  AA69              mov.l   24h[r6], r1
  FFF3F865  3970FC            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3F868  059BA3FE          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF3F86C  71652E            add     #2Eh, r6, r5 ; '.'
  FFF3F86F  E351              mov.l   r1, [r5]
  FFF3F871  FB12BBBD0000      mov.l   #byte_BDBB, r1  ; XREF OUT: 0x0000BDBB:byte_BDBB
  FFF3F877  0503A1FE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3F87B  FB12C7BD0000      mov.l   #byte_BDC7, r1  ; XREF OUT: 0x0000BDC7:byte_BDC7
  FFF3F881  05F9A0FE          bsr.a   sub_FFF2997A  ; XREF OUT: 0xFFF2997A:sub_FFF2997A
  FFF3F885  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3F88B  F84400            mov.b   #0, [r4]
  FFF3F88E  39A6F0            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3F891  3981F1            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3F894  3998F4            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3F897  6611              mov.l   #1, r1
  FFF3F899  39A2F6            bsr.w   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
  FFF3F89C  6605              mov.l   #0, r5
  FFF3F89E  FB42F5C00000      mov.l   #byte_C0F5, r4  ; XREF OUT: 0x0000C0F5:byte_C0F5
  FFF3F8A4  874D              mov.b   r5, 1Dh[r4]
  FFF3F8A6  93CD              mov.w   r5, 1Eh[r4]
  FFF3F8A8  CB45BC01          mov.b   r5, 1BCh[r4]
  FFF3F8AC  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3F8B2  834D              mov.b   r5, 0Dh[r4]
  FFF3F8B4  C375              mov.b   r5, [r7]
loc_FFF3F8B6:
  ; XREF IN: 0xFFF3F79C(Code_Near_Jump)
  FFF3F8B6  3F6702            rtsd    #8, r6-r7
