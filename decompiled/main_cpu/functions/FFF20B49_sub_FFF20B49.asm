; ============================================================================
; Function: sub_FFF20B49
; Address:  0xFFF20B49 - 0xFFF20B63 (size=26 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF20E56 (sub_FFF20E56) [Code_Near_Call]
; ============================================================================

sub_FFF20B49:
  ; XREF IN: 0xFFF20AFC(Data_Offset), 0xFFF20B36(Data_Offset)
  FFF20B49  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20B4F  594549            movu.b  49h[r4], r5
  FFF20B52  6601              mov.l   #0, r1
  FFF20B54  6865              shlr    #6, r5
  FFF20B56  5B55              movu.b  r5, r5
  FFF20B58  6115              cmp     #1, r5
  FFF20B5A  13                beq.s   loc_FFF20B5D  ; XREF OUT: 0xFFF20B5D:loc_FFF20B5D
  FFF20B5B  6611              mov.l   #1, r1
loc_FFF20B5D:
  ; XREF IN: 0xFFF20B5A(Code_Near_Jump)
  FFF20B5D  39F902            bsr.w   sub_FFF20E56  ; XREF OUT: 0xFFF20E56:sub_FFF20E56
  FFF20B60  6601              mov.l   #0, r1
  FFF20B62  02                rts
