; ============================================================================
; Function: sub_FFF4C69E
; Address:  0xFFF4C69E - 0xFFF4C6B3 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4C680 (sub_FFF4C680) [Code_Near_Jump]
;   <- 0xFFF4C69B (sub_FFF37AC0) [Code_Near_Jump]
; ============================================================================

sub_FFF4C69E:
  ; XREF IN: 0xFFF4C680(Code_Near_Jump), 0xFFF4C69B(Code_Near_Jump)
  FFF4C69E  FB42263B0000      mov.l   #byte_3B26, r4  ; XREF OUT: 0x00003B26:byte_3B26
  FFF4C6A4  B0C5              movu.b  2[r4], r5
  FFF4C6A6  6611              mov.l   #1, r1
  FFF4C6A8  6105              cmp     #0, r5
  FFF4C6AA  18                bne.s   loc_FFF4C6B2  ; XREF OUT: 0xFFF4C6B2:loc_FFF4C6B2
  FFF4C6AB  5C45              movu.w  [r4], r5
  FFF4C6AD  6105              cmp     #0, r5
  FFF4C6AF  13                beq.s   loc_FFF4C6B2  ; XREF OUT: 0xFFF4C6B2:loc_FFF4C6B2
  FFF4C6B0  6601              mov.l   #0, r1
loc_FFF4C6B2:
  ; XREF IN: 0xFFF4C6AA(Code_Near_Jump), 0xFFF4C6AF(Code_Near_Jump)
  FFF4C6B2  02                rts
