; ============================================================================
; Function: sub_FFF1AE70
; Address:  0xFFF1AE70 - 0xFFF1AE8B (size=27 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF0DC46 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF2CE8F (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF2CEAB (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF30A2C (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30B80 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF5D9BE (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5D9CC (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5DE09 (sub_FFF5DD10) [Code_Near_Call]
;   <- 0xFFF602AD (sub_FFF60259) [Code_Near_Call]
;   <- 0xFFF60382 (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF6038E (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF60510 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF6051D (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF60672 (sub_FFF60606) [Code_Near_Call]
;   <- 0xFFF6177B (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF617A1 (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF617AF (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF6181D (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF61849 (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF61856 (sub_FFF61746) [Code_Near_Call]
;   <- 0xFFF61957 (sub_FFF618E4) [Code_Near_Call]
;   <- 0xFFF61964 (sub_FFF618E4) [Code_Near_Call]
;   <- 0xFFF65035 (sub_FFF6502F) [Code_Near_Call]
;   <- 0xFFF65050 (sub_FFF6502F) [Code_Near_Call]
;   <- 0xFFF6E04E (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E05C (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF7431E (sub_FFF7420A) [Code_Near_Call]
; ============================================================================

sub_FFF1AE70:
  ; XREF IN: 0xFFF0DC46(Code_Near_Call), 0xFFF2CE8F(Code_Near_Call), 0xFFF2CEAB(Code_Near_Call), 0xFFF30A2C(Code_Near_Call), 0xFFF30B80(Code_Near_Call), 0xFFF5D9BE(Code_Near_Call), 0xFFF5D9CC(Code_Near_Call), 0xFFF5DE09(Code_Near_Call), ... (+19)
  FFF1AE70  2E11              bra.b   loc_FFF1AE81  ; XREF OUT: 0xFFF1AE81:loc_FFF1AE81
loc_FFF1AE72:
  ; XREF IN: 0xFFF1AE83(Code_Near_Jump)
  FFF1AE72  FD3815            movu.b  [r1+], r5
  FFF1AE75  755530            cmp     #30h, r5 ; '0'
  FFF1AE78  2910              blt.b   loc_FFF1AE88  ; XREF OUT: 0xFFF1AE88:loc_FFF1AE88
  FFF1AE7A  755539            cmp     #39h, r5 ; '9'
  FFF1AE7D  2A0B              bgt.b   loc_FFF1AE88  ; XREF OUT: 0xFFF1AE88:loc_FFF1AE88
  FFF1AE7F  6012              sub     #1, r2
loc_FFF1AE81:
  ; XREF IN: 0xFFF1AE70(Code_Near_Jump)
  FFF1AE81  6102              cmp     #0, r2
  FFF1AE83  2AEF              bgt.b   loc_FFF1AE72  ; XREF OUT: 0xFFF1AE72:loc_FFF1AE72
  FFF1AE85  6611              mov.l   #1, r1
  FFF1AE87  02                rts
loc_FFF1AE88:
  ; XREF IN: 0xFFF1AE78(Code_Near_Jump), 0xFFF1AE7D(Code_Near_Jump)
  FFF1AE88  6601              mov.l   #0, r1
  FFF1AE8A  02                rts
