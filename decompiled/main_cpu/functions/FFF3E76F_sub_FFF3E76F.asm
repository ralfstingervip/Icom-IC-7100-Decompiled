; ============================================================================
; Function: sub_FFF3E76F
; Address:  0xFFF3E76F - 0xFFF3E78D (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28D79 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF3F0D0 (sub_FFF3EFFB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E6A9 (sub_FFF3E6A9) [Code_Near_Call]
;   -> 0xFFF3E55A (sub_FFF3E55A) [Code_Near_Jump]
; ============================================================================

sub_FFF3E76F:
  ; XREF IN: 0xFFF28D79(Code_Near_Call), 0xFFF3F0D0(Code_Near_Call)
  FFF3E76F  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E775  F55518            btst    #5, 18h[r5].b
  FFF3E778  2014              beq.b   loc_FFF3E78C  ; XREF OUT: 0xFFF3E78C:loc_FFF3E78C
  FFF3E77A  392FFF            bsr.w   sub_FFF3E6A9  ; XREF OUT: 0xFFF3E6A9:sub_FFF3E6A9
  FFF3E77D  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E783  F55712            btst    #7, 12h[r5].b
  FFF3E786  16                beq.s   loc_FFF3E78C  ; XREF OUT: 0xFFF3E78C:loc_FFF3E78C
  FFF3E787  6601              mov.l   #0, r1
  FFF3E789  38D1FD            bra.w   sub_FFF3E55A  ; XREF OUT: 0xFFF3E55A:sub_FFF3E55A
loc_FFF3E78C:
  ; XREF IN: 0xFFF3E778(Code_Near_Jump), 0xFFF3E786(Code_Near_Jump)
  FFF3E78C  02                rts
