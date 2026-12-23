; ============================================================================
; Function: sub_FFF4F2FF
; Address:  0xFFF4F2FF - 0xFFF4F318 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECD1 (sub_FFF4EBC0) [Code_Near_Call]
; ============================================================================

sub_FFF4F2FF:
  ; XREF IN: 0xFFF4ECD1(Code_Near_Call)
  FFF4F2FF  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4F305  F454              btst    #4, [r5].b
  FFF4F307  2010              beq.b   loc_FFF4F317  ; XREF OUT: 0xFFF4F317:loc_FFF4F317
  FFF4F309  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4F30F  F446              btst    #6, [r4].b
  FFF4F311  16                beq.s   loc_FFF4F317  ; XREF OUT: 0xFFF4F317:loc_FFF4F317
  FFF4F312  F447              btst    #7, [r4].b
  FFF4F314  FCEC51            bmne    #3, [r5].b
loc_FFF4F317:
  ; XREF IN: 0xFFF4F307(Code_Near_Jump), 0xFFF4F311(Code_Near_Jump)
  FFF4F317  02                rts
