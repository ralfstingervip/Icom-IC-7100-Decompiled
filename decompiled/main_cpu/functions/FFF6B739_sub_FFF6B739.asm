; ============================================================================
; Function: sub_FFF6B739
; Address:  0xFFF6B739 - 0xFFF6B750 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38F4B (sub_FFF38F47) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B5B4 (sub_FFF6B5B4) [Code_Near_Jump]
; ============================================================================

sub_FFF6B739:
  ; XREF IN: 0xFFF38F4B(Code_Near_Call)
  FFF6B739  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B73F  5845              movu.b  [r4], r5
  FFF6B741  6105              cmp     #0, r5
  FFF6B743  210C              bne.b   loc_FFF6B74F  ; XREF OUT: 0xFFF6B74F:loc_FFF6B74F
  FFF6B745  6601              mov.l   #0, r1
  FFF6B747  F84436            mov.b   #36h, [r4] ; '6'
  FFF6B74A  EF12              mov.l   r1, r2
  FFF6B74C  3868FE            bra.w   sub_FFF6B5B4  ; XREF OUT: 0xFFF6B5B4:sub_FFF6B5B4
loc_FFF6B74F:
  ; XREF IN: 0xFFF6B743(Code_Near_Jump)
  FFF6B74F  02                rts
