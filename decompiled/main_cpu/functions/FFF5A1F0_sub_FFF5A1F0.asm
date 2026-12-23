; ============================================================================
; Function: sub_FFF5A1F0
; Address:  0xFFF5A1F0 - 0xFFF5A21E (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A1EA (sub_FFF5A1D4) [Code_Near_Call]
; ============================================================================

sub_FFF5A1F0:
  ; XREF IN: 0xFFF5A1EA(Code_Near_Call)
  FFF5A1F0  5B22              movu.b  r2, r2
  FFF5A1F2  6101              cmp     #0, r1
  FFF5A1F4  2029              beq.b   loc_FFF5A21D  ; XREF OUT: 0xFFF5A21D:loc_FFF5A21D
  FFF5A1F6  FB4264FB0000      mov.l   #byte_FB64, r4  ; XREF OUT: 0x0000FB64:byte_FB64
  FFF5A1FC  FEC245            movu.b  [r2, r4], r5
  FFF5A1FF  6115              cmp     #1, r5
  FFF5A201  2118              bne.b   loc_FFF5A219  ; XREF OUT: 0xFFF5A219:loc_FFF5A219
  FFF5A203  FB52CC680000      mov.l   #byte_68CC, r5  ; XREF OUT: 0x000068CC:byte_68CC
  FFF5A209  FED254            movu.w  [r2, r5], r4
  FFF5A20C  FB5230690000      mov.l   #byte_6930, r5  ; XREF OUT: 0x00006930:byte_6930
  FFF5A212  5C53              movu.w  [r5], r3
  FFF5A214  4343              sub     r4, r3
  FFF5A216  D313              mov.w   r3, [r1]
  FFF5A218  02                rts
loc_FFF5A219:
  ; XREF IN: 0xFFF5A201(Code_Near_Jump)
  FFF5A219  F819FFFF          mov.w   #-1, [r1]
loc_FFF5A21D:
  ; XREF IN: 0xFFF5A1F4(Code_Near_Jump)
  FFF5A21D  02                rts
