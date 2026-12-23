; ============================================================================
; Function: sub_FFF3D3A3
; Address:  0xFFF3D3A3 - 0xFFF3D3B5 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D3B7 (sub_FFF3D3B5) [Code_Near_Call]
; ============================================================================

sub_FFF3D3A3:
  ; XREF IN: 0xFFF3D3B7(Code_Near_Call)
  FFF3D3A3  5B14              movu.b  r1, r4
  FFF3D3A5  755461            cmp     #61h, r4 ; 'a'
  FFF3D3A8  290A              blt.b   loc_FFF3D3B2  ; XREF OUT: 0xFFF3D3B2:loc_FFF3D3B2
  FFF3D3AA  75547A            cmp     #7Ah, r4 ; 'z'
  FFF3D3AD  2A05              bgt.b   loc_FFF3D3B2  ; XREF OUT: 0xFFF3D3B2:loc_FFF3D3B2
  FFF3D3AF  7144E0            add     #-20h, r4, r4
loc_FFF3D3B2:
  ; XREF IN: 0xFFF3D3A8(Code_Near_Jump), 0xFFF3D3AD(Code_Near_Jump)
  FFF3D3B2  5B41              movu.b  r4, r1
  FFF3D3B4  02                rts
