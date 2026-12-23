; ============================================================================
; Function: sub_FFF04C1A
; Address:  0xFFF04C1A - 0xFFF04C49 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3F518 (sub_FFF3F511) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF04C1A:
  ; XREF IN: 0xFFF3F518(Code_Near_Call)
  FFF04C1A  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF04C20  F55707            btst    #7, 7[r5].b
  FFF04C23  2125              bne.b   loc_FFF04C48  ; XREF OUT: 0xFFF04C48:loc_FFF04C48
  FFF04C25  B251              movu.b  8[r5], r1
  FFF04C27  64F1              and     #0Fh, r1
  FFF04C29  05509800          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF04C2D  FB4293C10000      mov.l   #byte_C193, r4  ; XREF OUT: 0x0000C193:byte_C193
  FFF04C33  FEC145            movu.b  [r1, r4], r5
  FFF04C36  FB42FFD50000      mov.l   #byte_D5FF, r4  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF04C3C  C345              mov.b   r5, [r4]
  FFF04C3E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04C44  F056              bset    #6, [r5].b
  FFF04C46  F054              bset    #4, [r5].b
loc_FFF04C48:
  ; XREF IN: 0xFFF04C23(Code_Near_Jump)
  FFF04C48  02                rts
