; ============================================================================
; Function: sub_FFF0AE2F
; Address:  0xFFF0AE2F - 0xFFF0AE55 (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF18BBE (sub_FFF18BBE) [Code_Near_Call]
; ============================================================================

sub_FFF0AE2F:
  ; XREF IN: 0xFFF7D8E8(Data_Offset)
  FFF0AE2F  7EA6              push.l  r6
  FFF0AE31  EF16              mov.l   r1, r6
  FFF0AE33  6611              mov.l   #1, r1
  FFF0AE35  05F58903          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF0AE39  6101              cmp     #0, r1
  FFF0AE3B  16                beq.s   loc_FFF0AE41  ; XREF OUT: 0xFFF0AE41:loc_FFF0AE41
  FFF0AE3C  F86400            mov.b   #0, [r6]
  FFF0AE3F  2E10              bra.b   loc_FFF0AE4F  ; XREF OUT: 0xFFF0AE4F:loc_FFF0AE4F
loc_FFF0AE41:
  ; XREF IN: 0xFFF0AE3B(Code_Near_Jump)
  FFF0AE41  057DDD00          bsr.a   sub_FFF18BBE  ; XREF OUT: 0xFFF18BBE:sub_FFF18BBE
  FFF0AE45  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF0AE4B  5441              or      [r4], r1
  FFF0AE4D  C361              mov.b   r1, [r6]
loc_FFF0AE4F:
  ; XREF IN: 0xFFF0AE3F(Code_Near_Jump)
  FFF0AE4F  716101            add     #1, r6, r1
  FFF0AE52  3F6601            rtsd    #4, r6-r6
