; ============================================================================
; Function: sub_FFF590E4
; Address:  0xFFF590E4 - 0xFFF5910A (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Jump]
;   -> 0xFFF5906F (sub_FFF5906F) [Code_Near_Jump]
; ============================================================================

sub_FFF590E4:
  FFF590E4  5F22              movu.w  r2, r2
  FFF590E6  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF590EC  FDC125            shll    #1, r2, r5
  FFF590EF  4B54              add     r5, r4
  FFF590F1  FBF26C430000      mov.l   #byte_436C, r15  ; XREF OUT: 0x0000436C:byte_436C
  FFF590F7  B84D              movu.w  2[r4], r5
  FFF590F9  06C4F2            cmp     [r15].uw, r2
  FFF590FC  280B              bge.b   loc_FFF59107  ; XREF OUT: 0xFFF59107:loc_FFF59107
  FFF590FE  76058403          cmp     #384h, r5
  FFF59102  2205              bgeu.b  loc_FFF59107  ; XREF OUT: 0xFFF59107:loc_FFF59107
  FFF59104  38DAFE            bra.w   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
loc_FFF59107:
  ; XREF IN: 0xFFF590FC(Code_Near_Jump), 0xFFF59102(Code_Near_Jump)
  FFF59107  3868FF            bra.w   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
