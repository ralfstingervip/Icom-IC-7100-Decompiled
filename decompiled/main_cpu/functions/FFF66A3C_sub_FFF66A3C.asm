; ============================================================================
; Function: sub_FFF66A3C
; Address:  0xFFF66A3C - 0xFFF66A54 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF66FC8 (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF67480 (sub_FFF67380) [Code_Near_Call]
; ============================================================================

sub_FFF66A3C:
  ; XREF IN: 0xFFF66FC8(Code_Near_Call), 0xFFF67480(Code_Near_Call)
  FFF66A3C  66A1              mov.l   #0Ah, r1
  FFF66A3E  FB42EF200000      mov.l   #byte_20EF, r4  ; XREF OUT: 0x000020EF:byte_20EF
loc_FFF66A44:
  ; XREF IN: 0xFFF66A51(Code_Near_Jump)
  FFF66A44  FEC145            movu.b  [r1, r4], r5
  FFF66A47  7555FF            cmp     #-1, r5
  FFF66A4A  19                bne.s   loc_FFF66A53  ; XREF OUT: 0xFFF66A53:loc_FFF66A53
  FFF66A4B  6011              sub     #1, r1
  FFF66A4D  5B11              movu.b  r1, r1
  FFF66A4F  6101              cmp     #0, r1
  FFF66A51  2AF3              bgt.b   loc_FFF66A44  ; XREF OUT: 0xFFF66A44:loc_FFF66A44
loc_FFF66A53:
  ; XREF IN: 0xFFF66A4A(Code_Near_Jump)
  FFF66A53  02                rts
