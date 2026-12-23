; ============================================================================
; Function: sub_FFF4278F
; Address:  0xFFF4278F - 0xFFF427A6 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF427A6 (sub_FFF427A6) [Code_Near_Call]
; ============================================================================

sub_FFF4278F:
  ; XREF IN: 0xFFF875FC(Data_Offset)
  FFF4278F  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42795  F453              btst    #3, [r5].b
  FFF42797  1D                bne.s   loc_FFF4279C  ; XREF OUT: 0xFFF4279C:loc_FFF4279C
  FFF42798  7544F1            mov.l   #-0Fh, r4
  FFF4279B  08                bra.s   loc_FFF427A3  ; XREF OUT: 0xFFF427A3:loc_FFF427A3
loc_FFF4279C:
  ; XREF IN: 0xFFF42797(Code_Near_Jump)
  FFF4279C  5B11              movu.b  r1, r1
  FFF4279E  390800            bsr.w   sub_FFF427A6  ; XREF OUT: 0xFFF427A6:sub_FFF427A6
  FFF427A1  EF14              mov.l   r1, r4
loc_FFF427A3:
  ; XREF IN: 0xFFF4279B(Code_Near_Jump)
  FFF427A3  EF41              mov.l   r4, r1
  FFF427A5  02                rts
