; ============================================================================
; Function: sub_FFF4DFD2
; Address:  0xFFF4DFD2 - 0xFFF4DFF7 (size=37 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF347C5 (sub_FFF347B9) [Code_Near_Call]
;   <- 0xFFF347F0 (sub_FFF347D3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Jump]
; ============================================================================

sub_FFF4DFD2:
  ; XREF IN: 0xFFF347C5(Code_Near_Call), 0xFFF347F0(Code_Near_Call)
  FFF4DFD2  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF4DFD8  EF15              mov.l   r1, r5
  FFF4DFDA  C341              mov.b   r1, [r4]
  FFF4DFDC  5B11              movu.b  r1, r1
  FFF4DFDE  6101              cmp     #0, r1
  FFF4DFE0  2016              beq.b   loc_FFF4DFF6  ; XREF OUT: 0xFFF4DFF6:loc_FFF4DFF6
  FFF4DFE2  FB1297D60000      mov.l   #byte_D697, r1  ; XREF OUT: 0x0000D697:byte_D697
  FFF4DFE8  6102              cmp     #0, r2
  FFF4DFEA  17                beq.s   loc_FFF4DFF1  ; XREF OUT: 0xFFF4DFF1:loc_FFF4DFF1
  FFF4DFEB  754314            mov.l   #14h, r3
  FFF4DFEE  7F8F              smovf
  FFF4DFF0  02                rts
loc_FFF4DFF1:
  ; XREF IN: 0xFFF4DFEA(Code_Near_Jump)
  FFF4DFF1  5B52              movu.b  r5, r2
  FFF4DFF3  381BFF            bra.w   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
loc_FFF4DFF6:
  ; XREF IN: 0xFFF4DFE0(Code_Near_Jump)
  FFF4DFF6  02                rts
