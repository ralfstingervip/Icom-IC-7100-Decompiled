; ============================================================================
; Function: sub_FFF6BD78
; Address:  0xFFF6BD78 - 0xFFF6BDA3 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FC7A (sub_FFF1FC64) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF660F7 (sub_FFF660F7) [Code_Near_Call]
;   -> 0xFFF6BD4F (sub_FFF6BD4F) [Code_Near_Call]
; ============================================================================

sub_FFF6BD78:
  ; XREF IN: 0xFFF1FC7A(Code_Near_Call)
  FFF6BD78  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF6BD7E  F457              btst    #7, [r5].b
  FFF6BD80  2022              beq.b   loc_FFF6BDA2  ; XREF OUT: 0xFFF6BDA2:loc_FFF6BDA2
  FFF6BD82  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BD88  BACD              movu.w  16h[r4], r5
  FFF6BD8A  6105              cmp     #0, r5
  FFF6BD8C  12                beq.s   loc_FFF6BD96  ; XREF OUT: 0xFFF6BD96:loc_FFF6BD96
  FFF6BD8D  6602              mov.l   #0, r2
  FFF6BD8F  EF21              mov.l   r2, r1
  FFF6BD91  0566A3FF          bsr.a   sub_FFF660F7  ; XREF OUT: 0xFFF660F7:sub_FFF660F7
  FFF6BD95  0C                bra.s   loc_FFF6BD99  ; XREF OUT: 0xFFF6BD99:loc_FFF6BD99
loc_FFF6BD96:
  ; XREF IN: 0xFFF6BD8C(Code_Near_Jump)
  FFF6BD96  39B9FF            bsr.w   sub_FFF6BD4F  ; XREF OUT: 0xFFF6BD4F:sub_FFF6BD4F
loc_FFF6BD99:
  ; XREF IN: 0xFFF6BD95(Code_Near_Jump)
  FFF6BD99  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6BD9F  F054              bset    #4, [r5].b
  FFF6BDA1  02                rts
loc_FFF6BDA2:
  ; XREF IN: 0xFFF6BD80(Code_Near_Jump)
  FFF6BDA2  02                rts
