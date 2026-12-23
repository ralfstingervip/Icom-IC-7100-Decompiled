; ============================================================================
; Function: sub_FFF24089
; Address:  0xFFF24089 - 0xFFF2409F (size=22 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF24089:
  ; XREF IN: 0xFFF2409F(Data_Offset)
  FFF24089  6601              mov.l   #0, r1
  FFF2408B  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF24091  C74198            mov.b   r1, 98h[r4]
  FFF24094  05F304FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF24098  05709D02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF2409C  6601              mov.l   #0, r1
  FFF2409E  02                rts
