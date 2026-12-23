; ============================================================================
; Function: sub_FFF04BFE
; Address:  0xFFF04BFE - 0xFFF04C1A (size=54 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF1F0EE (sub_FFF1F0E6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF04BFE..0xFFF04C1A ---
sub_FFF04BFE:
  ; XREF IN: 0xFFF1F0EE(Code_Near_Call)
  FFF04BFE  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF04C04  B251              movu.b  8[r5], r1
  FFF04C06  64F1              and     #0Fh, r1
  FFF04C08  05719800          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF04C0C  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF04C12  F55707            btst    #7, 7[r5].b
  FFF04C15  FCDB22            scgeu.l r2
  FFF04C18  2ECC              bra.b   loc_FFF04BE4  ; XREF OUT: 0xFFF04BE4:loc_FFF04BE4
; --- Chunk 0xFFF04BE4..0xFFF04BFE ---
loc_FFF04BE4:
  ; XREF IN: 0xFFF04C18(Code_Near_Jump)
  FFF04BE4  5B22              movu.b  r2, r2
  FFF04BE6  6102              cmp     #0, r2
  FFF04BE8  2115              bne.b   loc_FFF04BFD  ; XREF OUT: 0xFFF04BFD:loc_FFF04BFD
  FFF04BEA  FB32FFD50000      mov.l   #byte_D5FF, r3  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF04BF0  5834              movu.b  [r3], r4
  FFF04BF2  FB5293C10000      mov.l   #byte_C193, r5  ; XREF OUT: 0x0000C193:byte_C193
  FFF04BF8  5B11              movu.b  r1, r1
  FFF04BFA  FE0154            mov.b   r4, [r1, r5]
loc_FFF04BFD:
  ; XREF IN: 0xFFF04BE8(Code_Near_Jump)
  FFF04BFD  02                rts
