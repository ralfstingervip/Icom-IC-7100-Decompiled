; ============================================================================
; Function: sub_FFF49930
; Address:  0xFFF49930 - 0xFFF49950 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF315D8 (sub_FFF315A4) [Code_Near_Call]
; ============================================================================

sub_FFF49930:
  ; XREF IN: 0xFFF315D8(Code_Near_Call)
  FFF49930  6601              mov.l   #0, r1
  FFF49932  66C3              mov.l   #0Ch, r3
  FFF49934  FB420FE20000      mov.l   #byte_E20F, r4  ; XREF OUT: 0x0000E20F:byte_E20F
loc_FFF4993A:
  ; XREF IN: 0xFFF4994B(Code_Near_Jump)
  FFF4993A  5845              movu.b  [r4], r5
  FFF4993C  6105              cmp     #0, r5
  FFF4993E  2B09              ble.b   loc_FFF49947  ; XREF OUT: 0xFFF49947:loc_FFF49947
  FFF49940  755563            cmp     #63h, r5 ; 'c'
  FFF49943  2A04              bgt.b   loc_FFF49947  ; XREF OUT: 0xFFF49947:loc_FFF49947
  FFF49945  6211              add     #1, r1
loc_FFF49947:
  ; XREF IN: 0xFFF4993E(Code_Near_Jump), 0xFFF49943(Code_Near_Jump)
  FFF49947  6214              add     #1, r4
  FFF49949  6013              sub     #1, r3
  FFF4994B  21EF              bne.b   loc_FFF4993A  ; XREF OUT: 0xFFF4993A:loc_FFF4993A
  FFF4994D  5B11              movu.b  r1, r1
  FFF4994F  02                rts
