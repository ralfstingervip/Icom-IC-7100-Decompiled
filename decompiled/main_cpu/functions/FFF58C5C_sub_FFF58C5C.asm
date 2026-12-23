; ============================================================================
; Function: sub_FFF58C5C
; Address:  0xFFF58C5C - 0xFFF58C80 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5243B (sub_FFF52433) [Code_Near_Call]
; ============================================================================

sub_FFF58C5C:
  ; XREF IN: 0xFFF5243B(Code_Near_Call)
  FFF58C5C  6601              mov.l   #0, r1
  FFF58C5E  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
loc_FFF58C64:
  ; XREF IN: 0xFFF58C75(Code_Near_Jump)
  FFF58C64  FED145            movu.w  [r1, r4], r5
  FFF58C67  76058403          cmp     #384h, r5
  FFF58C6B  220C              bgeu.b  loc_FFF58C77  ; XREF OUT: 0xFFF58C77:loc_FFF58C77
  FFF58C6D  6211              add     #1, r1
  FFF58C6F  5F11              movu.w  r1, r1
  FFF58C71  76018403          cmp     #384h, r1
  FFF58C75  23EF              bltu.b  loc_FFF58C64  ; XREF OUT: 0xFFF58C64:loc_FFF58C64
loc_FFF58C77:
  ; XREF IN: 0xFFF58C6B(Code_Near_Jump)
  FFF58C77  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF58C7D  D341              mov.w   r1, [r4]
  FFF58C7F  02                rts
