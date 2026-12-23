; ============================================================================
; Function: sub_FFF0AD23
; Address:  0xFFF0AD23 - 0xFFF0AD41 (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AD23:
  ; XREF IN: 0xFFF7D528(Data_Offset)
  FFF0AD23  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0AD29  F457              btst    #7, [r5].b
  FFF0AD2B  210F              bne.b   loc_FFF0AD3A  ; XREF OUT: 0xFFF0AD3A:loc_FFF0AD3A
  FFF0AD2D  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF0AD33  EC52              mov.l   [r5], r2
  FFF0AD35  6613              mov.l   #1, r3
  FFF0AD37  3878FC            bra.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
loc_FFF0AD3A:
  ; XREF IN: 0xFFF0AD2B(Code_Near_Jump)
  FFF0AD3A  7545FF            mov.l   #-1, r5
  FFF0AD3D  FD2015            mov.b   r5, [r1+]
  FFF0AD40  02                rts
