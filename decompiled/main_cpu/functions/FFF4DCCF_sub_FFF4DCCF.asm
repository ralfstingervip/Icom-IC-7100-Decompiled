; ============================================================================
; Function: sub_FFF4DCCF
; Address:  0xFFF4DCCF - 0xFFF4DCFA (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4F3C2 (sub_FFF4F3B3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF36DF5 (sub_FFF36DF5) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
; ============================================================================

sub_FFF4DCCF:
  ; XREF IN: 0xFFF4F3C2(Code_Near_Call)
  FFF4DCCF  052691FE          bsr.a   sub_FFF36DF5  ; XREF OUT: 0xFFF36DF5:sub_FFF36DF5
  FFF4DCD3  6101              cmp     #0, r1
  FFF4DCD5  2013              beq.b   loc_FFF4DCE8  ; XREF OUT: 0xFFF4DCE8:loc_FFF4DCE8
  FFF4DCD7  05F190FE          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF4DCDB  6111              cmp     #1, r1
  FFF4DCDD  211A              bne.b   loc_FFF4DCF7  ; XREF OUT: 0xFFF4DCF7:loc_FFF4DCF7
  FFF4DCDF  FB420CD40000      mov.l   #byte_D40C, r4  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF4DCE5  B145              movu.b  4[r4], r5
  FFF4DCE7  09                bra.s   loc_FFF4DCF0  ; XREF OUT: 0xFFF4DCF0:loc_FFF4DCF0
loc_FFF4DCE8:
  ; XREF IN: 0xFFF4DCD5(Code_Near_Jump)
  FFF4DCE8  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4DCEE  B245              movu.b  8[r4], r5
loc_FFF4DCF0:
  ; XREF IN: 0xFFF4DCE7(Code_Near_Jump)
  FFF4DCF0  64F5              and     #0Fh, r5
  FFF4DCF2  6601              mov.l   #0, r1
  FFF4DCF4  6185              cmp     #8, r5
  FFF4DCF6  1B                bne.s   loc_FFF4DCF9  ; XREF OUT: 0xFFF4DCF9:loc_FFF4DCF9
loc_FFF4DCF7:
  ; XREF IN: 0xFFF4DCDD(Code_Near_Jump)
  FFF4DCF7  6611              mov.l   #1, r1
loc_FFF4DCF9:
  ; XREF IN: 0xFFF4DCF6(Code_Near_Jump)
  FFF4DCF9  02                rts
