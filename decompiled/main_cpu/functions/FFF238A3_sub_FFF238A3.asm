; ============================================================================
; Function: sub_FFF238A3
; Address:  0xFFF238A3 - 0xFFF238D4 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28CFF (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Jump]
; ============================================================================

sub_FFF238A3:
  ; XREF IN: 0xFFF28CFF(Code_Near_Call)
  FFF238A3  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF238A9  F456              btst    #6, [r5].b
  FFF238AB  2028              beq.b   loc_FFF238D3  ; XREF OUT: 0xFFF238D3:loc_FFF238D3
  FFF238AD  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF238B3  B93C              movu.w  0Ah[r3], r4
  FFF238B5  6144              cmp     #4, r4
  FFF238B7  211A              bne.b   loc_FFF238D1  ; XREF OUT: 0xFFF238D1:loc_FFF238D1
  FFF238B9  FB3262340000      mov.l   #byte_3462, r3  ; XREF OUT: 0x00003462:byte_3462
  FFF238BF  5834              movu.b  [r3], r4
  FFF238C1  6114              cmp     #1, r4
  FFF238C3  210E              bne.b   loc_FFF238D1  ; XREF OUT: 0xFFF238D1:loc_FFF238D1
  FFF238C5  FB42FCAA0000      mov.l   #byte_AAFC, r4  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF238CB  F443              btst    #3, [r4].b
  FFF238CD  1E                bne.s   loc_FFF238D3  ; XREF OUT: 0xFFF238D3:loc_FFF238D3
  FFF238CE  F453              btst    #3, [r5].b
  FFF238D0  13                beq.s   loc_FFF238D3  ; XREF OUT: 0xFFF238D3:loc_FFF238D3
loc_FFF238D1:
  ; XREF IN: 0xFFF238B7(Code_Near_Jump), 0xFFF238C3(Code_Near_Jump)
  FFF238D1  2E27              bra.b   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
loc_FFF238D3:
  ; XREF IN: 0xFFF238AB(Code_Near_Jump), 0xFFF238CD(Code_Near_Jump), 0xFFF238D0(Code_Near_Jump)
  FFF238D3  02                rts
