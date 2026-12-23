; ============================================================================
; Function: sub_FFF4CDCD
; Address:  0xFFF4CDCD - 0xFFF4CE38 (size=107 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4CE38 (sub_FFF4CE38) [Code_Near_Call]
;   -> 0xFFF4C976 (sub_FFF4C976) [Code_Near_Call]
;   -> 0xFFF4C660 (sub_FFF4C660) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEBC: '        '
; ============================================================================

sub_FFF4CDCD:
  ; XREF IN: 0xFFF4C83B(Data_Offset)
  FFF4CDCD  7EA6              push.l  r6
  FFF4CDCF  EF26              mov.l   r2, r6
  FFF4CDD1  EF12              mov.l   r1, r2
  FFF4CDD3  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CDD9  6683              mov.l   #8, r3
  FFF4CDDB  7F8F              smovf
  FFF4CDDD  FB22BCEEF9FF      mov.l   #asc_FFF9EEBC, r2; "        "  ; XREF OUT: 0xFFF9EEBC:asc_FFF9EEBC
  FFF4CDE3  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CDE9  6683              mov.l   #8, r3
  FFF4CDEB  0510E802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4CDEF  6101              cmp     #0, r1
  FFF4CDF1  2113              bne.b   loc_FFF4CE04  ; XREF OUT: 0xFFF4CE04:loc_FFF4CE04
  FFF4CDF3  6603              mov.l   #0, r3
  FFF4CDF5  6612              mov.l   #1, r2
  FFF4CDF7  66D1              mov.l   #0Dh, r1
  FFF4CDF9  05B541FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF4CDFD  F86402            mov.b   #2, [r6]
  FFF4CE00  6606              mov.l   #0, r6
  FFF4CE02  2E29              bra.b   loc_FFF4CE2B  ; XREF OUT: 0xFFF4CE2B:loc_FFF4CE2B
loc_FFF4CE04:
  ; XREF IN: 0xFFF4CDF1(Code_Near_Jump)
  FFF4CE04  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CE0A  392E00            bsr.w   sub_FFF4CE38  ; XREF OUT: 0xFFF4CE38:sub_FFF4CE38
  FFF4CE0D  6101              cmp     #0, r1
  FFF4CE0F  16                beq.s   loc_FFF4CE15  ; XREF OUT: 0xFFF4CE15:loc_FFF4CE15
  FFF4CE10  F86402            mov.b   #2, [r6]
  FFF4CE13  2E0F              bra.b   loc_FFF4CE22  ; XREF OUT: 0xFFF4CE22:loc_FFF4CE22
loc_FFF4CE15:
  ; XREF IN: 0xFFF4CE0F(Code_Near_Jump)
  FFF4CE15  3961FB            bsr.w   sub_FFF4C976  ; XREF OUT: 0xFFF4C976:sub_FFF4C976
  FFF4CE18  6101              cmp     #0, r1
  FFF4CE1A  15                beq.s   loc_FFF4CE1F  ; XREF OUT: 0xFFF4CE1F:loc_FFF4CE1F
  FFF4CE1B  F86400            mov.b   #0, [r6]
  FFF4CE1E  0C                bra.s   loc_FFF4CE22  ; XREF OUT: 0xFFF4CE22:loc_FFF4CE22
loc_FFF4CE1F:
  ; XREF IN: 0xFFF4CE1A(Code_Near_Jump)
  FFF4CE1F  F86404            mov.b   #4, [r6]
loc_FFF4CE22:
  ; XREF IN: 0xFFF4CE13(Code_Near_Jump), 0xFFF4CE1E(Code_Near_Jump)
  FFF4CE22  053EF8FF          bsr.a   sub_FFF4C660  ; XREF OUT: 0xFFF4C660:sub_FFF4C660
  FFF4CE26  39040A            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CE29  6626              mov.l   #2, r6
loc_FFF4CE2B:
  ; XREF IN: 0xFFF4CE02(Code_Near_Jump)
  FFF4CE2B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CE31  F054              bset    #4, [r5].b
  FFF4CE33  EF61              mov.l   r6, r1
  FFF4CE35  3F6601            rtsd    #4, r6-r6
