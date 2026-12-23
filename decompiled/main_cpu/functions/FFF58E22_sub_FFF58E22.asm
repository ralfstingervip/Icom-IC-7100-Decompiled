; ============================================================================
; Function: sub_FFF58E22
; Address:  0xFFF58E22 - 0xFFF58E39 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF58E07 (sub_FFF58E07) [Code_Near_Jump]
; ============================================================================

sub_FFF58E22:
  FFF58E22  5F11              movu.w  r1, r1
  FFF58E24  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF58E2A  6C11              shll    #1, r1
  FFF58E2C  4B14              add     r1, r4
  FFF58E2E  B849              movu.w  2[r4], r1
  FFF58E30  76018403          cmp     #384h, r1
  FFF58E34  2204              bgeu.b  loc_FFF58E38  ; XREF OUT: 0xFFF58E38:loc_FFF58E38
  FFF58E36  2ED1              bra.b   sub_FFF58E07  ; XREF OUT: 0xFFF58E07:sub_FFF58E07
loc_FFF58E38:
  ; XREF IN: 0xFFF58E34(Code_Near_Jump)
  FFF58E38  02                rts
