; ============================================================================
; Function: sub_FFF2CBC6
; Address:  0xFFF2CBC6 - 0xFFF2CBE2 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C397 (sub_FFF2C2D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2CD5F (sub_FFF2CD5F) [Code_Near_Call]
; ============================================================================

sub_FFF2CBC6:
  ; XREF IN: 0xFFF2C397(Code_Near_Call)
  FFF2CBC6  EF14              mov.l   r1, r4
  FFF2CBC8  EF25              mov.l   r2, r5
  FFF2CBCA  EF32              mov.l   r3, r2
  FFF2CBCC  6040              sub     #4, sp
  FFF2CBCE  F80400            mov.b   #0, 4+var_4[sp]
  FFF2CBD1  FB1256B10000      mov.l   #byte_B156, r1  ; XREF OUT: 0x0000B156:byte_B156
  FFF2CBD7  5B44              movu.b  r4, r4
  FFF2CBD9  5B53              movu.b  r5, r3
  FFF2CBDB  5B22              movu.b  r2, r2
  FFF2CBDD  398201            bsr.w   sub_FFF2CD5F  ; XREF OUT: 0xFFF2CD5F:sub_FFF2CD5F
  FFF2CBE0  6701              rtsd    #1
