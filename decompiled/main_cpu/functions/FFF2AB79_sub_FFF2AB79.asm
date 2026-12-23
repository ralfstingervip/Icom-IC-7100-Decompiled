; ============================================================================
; Function: sub_FFF2AB79
; Address:  0xFFF2AB79 - 0xFFF2AB96 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2A996 (sub_FFF2A98E) [Code_Near_Call]
; ============================================================================

sub_FFF2AB79:
  ; XREF IN: 0xFFF2A996(Code_Near_Call)
  FFF2AB79  5B11              movu.b  r1, r1
  FFF2AB7B  6121              cmp     #2, r1
  FFF2AB7D  210D              bne.b   loc_FFF2AB8A  ; XREF OUT: 0xFFF2AB8A:loc_FFF2AB8A
  FFF2AB7F  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2AB85  5C41              movu.w  [r4], r1
  FFF2AB87  6211              add     #1, r1
  FFF2AB89  0A                bra.s   loc_FFF2AB93  ; XREF OUT: 0xFFF2AB93:loc_FFF2AB93
loc_FFF2AB8A:
  ; XREF IN: 0xFFF2AB7D(Code_Near_Jump)
  FFF2AB8A  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AB90  59414B            movu.b  4Bh[r4], r1
loc_FFF2AB93:
  ; XREF IN: 0xFFF2AB89(Code_Near_Jump)
  FFF2AB93  5B11              movu.b  r1, r1
  FFF2AB95  02                rts
