; ============================================================================
; Function: sub_FFF127AF
; Address:  0xFFF127AF - 0xFFF127C3 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF13226 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF13312 (sub_FFF1268F) [Code_Near_Call]
; ============================================================================

sub_FFF127AF:
  ; XREF IN: 0xFFF13226(Code_Near_Call), 0xFFF13312(Code_Near_Call)
  FFF127AF  5B11              movu.b  r1, r1
  FFF127B1  755132            cmp     #32h, r1 ; '2'
  FFF127B4  1D                bne.s   loc_FFF127B9  ; XREF OUT: 0xFFF127B9:loc_FFF127B9
  FFF127B5  754118            mov.l   #18h, r1
  FFF127B8  08                bra.s   loc_FFF127C0  ; XREF OUT: 0xFFF127C0:loc_FFF127C0
loc_FFF127B9:
  ; XREF IN: 0xFFF127B4(Code_Near_Jump)
  FFF127B9  755118            cmp     #18h, r1
  FFF127BC  2904              blt.b   loc_FFF127C0  ; XREF OUT: 0xFFF127C0:loc_FFF127C0
  FFF127BE  6211              add     #1, r1
loc_FFF127C0:
  ; XREF IN: 0xFFF127B8(Code_Near_Jump), 0xFFF127BC(Code_Near_Jump)
  FFF127C0  5B11              movu.b  r1, r1
  FFF127C2  02                rts
