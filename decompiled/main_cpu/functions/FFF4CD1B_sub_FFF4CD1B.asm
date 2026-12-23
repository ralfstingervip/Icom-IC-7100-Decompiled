; ============================================================================
; Function: sub_FFF4CD1B
; Address:  0xFFF4CD1B - 0xFFF4CD86 (size=107 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF4CD86 (sub_FFF4CD86) [Code_Near_Call]
;   -> 0xFFF4C976 (sub_FFF4C976) [Code_Near_Call]
;   -> 0xFFF4C660 (sub_FFF4C660) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEBC: '        '
; ============================================================================

sub_FFF4CD1B:
  ; XREF IN: 0xFFF4C81B(Data_Offset)
  FFF4CD1B  7EA6              push.l  r6
  FFF4CD1D  EF26              mov.l   r2, r6
  FFF4CD1F  EF12              mov.l   r1, r2
  FFF4CD21  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CD27  6683              mov.l   #8, r3
  FFF4CD29  7F8F              smovf
  FFF4CD2B  FB22BCEEF9FF      mov.l   #asc_FFF9EEBC, r2; "        "  ; XREF OUT: 0xFFF9EEBC:asc_FFF9EEBC
  FFF4CD31  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CD37  6683              mov.l   #8, r3
  FFF4CD39  05C2E802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4CD3D  6101              cmp     #0, r1
  FFF4CD3F  2113              bne.b   loc_FFF4CD52  ; XREF OUT: 0xFFF4CD52:loc_FFF4CD52
  FFF4CD41  6603              mov.l   #0, r3
  FFF4CD43  6612              mov.l   #1, r2
  FFF4CD45  66D1              mov.l   #0Dh, r1
  FFF4CD47  056742FC          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF4CD4B  F86402            mov.b   #2, [r6]
  FFF4CD4E  6606              mov.l   #0, r6
  FFF4CD50  2E29              bra.b   loc_FFF4CD79  ; XREF OUT: 0xFFF4CD79:loc_FFF4CD79
loc_FFF4CD52:
  ; XREF IN: 0xFFF4CD3F(Code_Near_Jump)
  FFF4CD52  FB12D9E60000      mov.l   #byte_E6D9, r1  ; XREF OUT: 0x0000E6D9:byte_E6D9
  FFF4CD58  392E00            bsr.w   sub_FFF4CD86  ; XREF OUT: 0xFFF4CD86:sub_FFF4CD86
  FFF4CD5B  6101              cmp     #0, r1
  FFF4CD5D  16                beq.s   loc_FFF4CD63  ; XREF OUT: 0xFFF4CD63:loc_FFF4CD63
  FFF4CD5E  F86402            mov.b   #2, [r6]
  FFF4CD61  2E0F              bra.b   loc_FFF4CD70  ; XREF OUT: 0xFFF4CD70:loc_FFF4CD70
loc_FFF4CD63:
  ; XREF IN: 0xFFF4CD5D(Code_Near_Jump)
  FFF4CD63  3913FC            bsr.w   sub_FFF4C976  ; XREF OUT: 0xFFF4C976:sub_FFF4C976
  FFF4CD66  6101              cmp     #0, r1
  FFF4CD68  15                beq.s   loc_FFF4CD6D  ; XREF OUT: 0xFFF4CD6D:loc_FFF4CD6D
  FFF4CD69  F86400            mov.b   #0, [r6]
  FFF4CD6C  0C                bra.s   loc_FFF4CD70  ; XREF OUT: 0xFFF4CD70:loc_FFF4CD70
loc_FFF4CD6D:
  ; XREF IN: 0xFFF4CD68(Code_Near_Jump)
  FFF4CD6D  F86404            mov.b   #4, [r6]
loc_FFF4CD70:
  ; XREF IN: 0xFFF4CD61(Code_Near_Jump), 0xFFF4CD6C(Code_Near_Jump)
  FFF4CD70  05F0F8FF          bsr.a   sub_FFF4C660  ; XREF OUT: 0xFFF4C660:sub_FFF4C660
  FFF4CD74  39B60A            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CD77  6626              mov.l   #2, r6
loc_FFF4CD79:
  ; XREF IN: 0xFFF4CD50(Code_Near_Jump)
  FFF4CD79  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4CD7F  F054              bset    #4, [r5].b
  FFF4CD81  EF61              mov.l   r6, r1
  FFF4CD83  3F6601            rtsd    #4, r6-r6
