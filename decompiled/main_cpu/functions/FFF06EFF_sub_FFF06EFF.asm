; ============================================================================
; Function: sub_FFF06EFF
; Address:  0xFFF06EFF - 0xFFF06F11 (size=18 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF06EEA (sub_FFF06ECA) [Code_Near_Jump]
;   <- 0xFFF082DD (sub_FFF08244) [Code_Near_Call]
;   <- 0xFFF21A5A (sub_FFF219FD) [Code_Near_Call]
;   <- 0xFFF21C5B (sub_FFF21BD0) [Code_Near_Call]
;   <- 0xFFF3A1F2 (sub_FFF3A1B3) [Code_Near_Jump]
;   <- 0xFFF3CAD9 (sub_FFF3CABA) [Code_Near_Call]
;   <- 0xFFF3E68C (sub_FFF3E674) [Code_Near_Call]
;   <- 0xFFF3EBC6 (sub_FFF3EB9F) [Code_Near_Call]
;   <- 0xFFF3EC88 (sub_FFF3EC46) [Code_Near_Jump]
;   <- 0xFFF3EF35 (sub_FFF3EF15) [Code_Near_Call]
; ============================================================================

sub_FFF06EFF:
  ; XREF IN: 0xFFF06EEA(Code_Near_Jump), 0xFFF082DD(Code_Near_Call), 0xFFF21A5A(Code_Near_Call), 0xFFF21C5B(Code_Near_Call), 0xFFF3A1F2(Code_Near_Jump), 0xFFF3CAD9(Code_Near_Call), 0xFFF3E68C(Code_Near_Call), 0xFFF3EBC6(Code_Near_Call), ... (+2)
  FFF06EFF  FB52BF8A0000      mov.l   #byte_8ABF, r5  ; XREF OUT: 0x00008ABF:byte_8ABF
  FFF06F05  F457              btst    #7, [r5].b
  FFF06F07  19                bne.s   loc_FFF06F10  ; XREF OUT: 0xFFF06F10:loc_FFF06F10
  FFF06F08  FB523D8A0000      mov.l   #byte_8A3D, r5  ; XREF OUT: 0x00008A3D:byte_8A3D
  FFF06F0E  F054              bset    #4, [r5].b
loc_FFF06F10:
  ; XREF IN: 0xFFF06F07(Code_Near_Jump)
  FFF06F10  02                rts
