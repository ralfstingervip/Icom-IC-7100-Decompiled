; ============================================================================
; Function: sub_FFF24F65
; Address:  0xFFF24F65 - 0xFFF24F9B (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E46 (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF11D3E (sub_FFF11D3E) [Code_Near_Call]
;   -> 0xFFF4D63D (sub_FFF4D63D) [Code_Near_Jump]
; ============================================================================

sub_FFF24F65:
  ; XREF IN: 0xFFF28E46(Code_Near_Call)
  FFF24F65  FB22FAAE0000      mov.l   #byte_AEFA, r2  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24F6B  5825              movu.b  [r2], r5
  FFF24F6D  6105              cmp     #0, r5
  FFF24F6F  2024              beq.b   loc_FFF24F93  ; XREF OUT: 0xFFF24F93:loc_FFF24F93
  FFF24F71  FB4200AF0000      mov.l   #byte_AF00, r4  ; XREF OUT: 0x0000AF00:byte_AF00
  FFF24F77  5845              movu.b  [r4], r5
  FFF24F79  6105              cmp     #0, r5
  FFF24F7B  2018              beq.b   loc_FFF24F93  ; XREF OUT: 0xFFF24F93:loc_FFF24F93
  FFF24F7D  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF24F83  45350E            cmp     0Eh[r3], r5
  FFF24F86  2A0D              bgt.b   loc_FFF24F93  ; XREF OUT: 0xFFF24F93:loc_FFF24F93
  FFF24F88  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24F8E  F054              bset    #4, [r5].b
  FFF24F90  F82400            mov.b   #0, [r2]
loc_FFF24F93:
  ; XREF IN: 0xFFF24F6F(Code_Near_Jump), 0xFFF24F7B(Code_Near_Jump), 0xFFF24F86(Code_Near_Jump)
  FFF24F93  05ABCDFE          bsr.a   sub_FFF11D3E  ; XREF OUT: 0xFFF11D3E:sub_FFF11D3E
  FFF24F97  04A68602          bra.a   sub_FFF4D63D  ; XREF OUT: 0xFFF4D63D:sub_FFF4D63D
