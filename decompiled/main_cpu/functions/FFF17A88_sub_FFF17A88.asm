; ============================================================================
; Function: sub_FFF17A88
; Address:  0xFFF17A88 - 0xFFF17AE8 (size=96 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1BD37 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BD3B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF17B50 (sub_FFF17B50) [Code_Near_Call]
;   -> 0xFFF17B1A (sub_FFF17B1A) [Code_Near_Call]
; ============================================================================

sub_FFF17A88:
  ; XREF IN: 0xFFF1BD37(Code_Near_Call)
  FFF17A88  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17A8E  F84400            mov.b   #0, [r4]
  FFF17A91  39BF00            bsr.w   sub_FFF17B50  ; XREF OUT: 0xFFF17B50:sub_FFF17B50
  FFF17A94  2E26              bra.b   loc_FFF17ABA  ; XREF OUT: 0xFFF17ABA:loc_FFF17ABA
loc_FFF17A96:
  ; XREF IN: 0xFFF1BD3B(Code_Near_Call)
  FFF17A96  6605              mov.l   #0, r5
  FFF17A98  FB42A3A80000      mov.l   #byte_A8A3, r4  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17A9E  C345              mov.b   r5, [r4]
  FFF17AA0  FB42A0A80000      mov.l   #byte_A8A0, r4  ; XREF OUT: 0x0000A8A0:byte_A8A0
  FFF17AA6  C345              mov.b   r5, [r4]
  FFF17AA8  FB42A1A80000      mov.l   #byte_A8A1, r4  ; XREF OUT: 0x0000A8A1:byte_A8A1
  FFF17AAE  C345              mov.b   r5, [r4]
  FFF17AB0  FB42A2A80000      mov.l   #byte_A8A2, r4  ; XREF OUT: 0x0000A8A2:byte_A8A2
  FFF17AB6  F84440            mov.b   #40h, [r4] ; '@'
  FFF17AB9  02                rts
loc_FFF17ABA:
  ; XREF IN: 0xFFF17A94(Code_Near_Jump)
  FFF17ABA  7EA6              push.l  r6
  FFF17ABC  6616              mov.l   #1, r6
loc_FFF17ABE:
  ; XREF IN: 0xFFF17ACC(Code_Near_Jump)
  FFF17ABE  EF61              mov.l   r6, r1
  FFF17AC0  395A00            bsr.w   sub_FFF17B1A  ; XREF OUT: 0xFFF17B1A:sub_FFF17B1A
  FFF17AC3  6101              cmp     #0, r1
  FFF17AC5  19                bne.s   loc_FFF17ACE  ; XREF OUT: 0xFFF17ACE:loc_FFF17ACE
  FFF17AC6  6216              add     #1, r6
  FFF17AC8  5B66              movu.b  r6, r6
  FFF17ACA  6146              cmp     #4, r6
  FFF17ACC  2BF2              ble.b   loc_FFF17ABE  ; XREF OUT: 0xFFF17ABE:loc_FFF17ABE
loc_FFF17ACE:
  ; XREF IN: 0xFFF17AC5(Code_Near_Jump)
  FFF17ACE  6101              cmp     #0, r1
  FFF17AD0  1B                bne.s   loc_FFF17AD3  ; XREF OUT: 0xFFF17AD3:loc_FFF17AD3
  FFF17AD1  6606              mov.l   #0, r6
loc_FFF17AD3:
  ; XREF IN: 0xFFF17AD0(Code_Near_Jump)
  FFF17AD3  FB4259A80000      mov.l   #byte_A859, r4  ; XREF OUT: 0x0000A859:byte_A859
  FFF17AD9  C346              mov.b   r6, [r4]
  FFF17ADB  6011              sub     #1, r1
  FFF17ADD  FB425AA80000      mov.l   #byte_A85A, r4  ; XREF OUT: 0x0000A85A:byte_A85A
  FFF17AE3  C341              mov.b   r1, [r4]
  FFF17AE5  3F6601            rtsd    #4, r6-r6
