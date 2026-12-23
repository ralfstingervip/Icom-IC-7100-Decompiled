; ============================================================================
; Function: sub_FFF32E08
; Address:  0xFFF32E08 - 0xFFF32E1E (size=22 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
;   -> 0xFFF6B59B (sub_FFF6B59B) [Code_Near_Call]
; ============================================================================

sub_FFF32E08:
  ; XREF IN: 0xFFF8182C(Data_Offset)
  FFF32E08  39BBB8            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF32E0B  05908703          bsr.a   sub_FFF6B59B  ; XREF OUT: 0xFFF6B59B:sub_FFF6B59B
  FFF32E0F  6101              cmp     #0, r1
  FFF32E11  210C              bne.b   loc_FFF32E1D  ; XREF OUT: 0xFFF32E1D:loc_FFF32E1D
  FFF32E13  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF32E19  F9449400          mov.b   #0, 94h[r4]
loc_FFF32E1D:
  ; XREF IN: 0xFFF32E11(Code_Near_Jump)
  FFF32E1D  02                rts
