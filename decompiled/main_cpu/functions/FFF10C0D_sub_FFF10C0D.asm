; ============================================================================
; Function: sub_FFF10C0D
; Address:  0xFFF10C0D - 0xFFF10C32 (size=37 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF0585C (sub_FFF05814) [Code_Near_Call]
;   <- 0xFFF05862 (sub_FFF05814) [Code_Near_Call]
;   <- 0xFFF0599A (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF05A54 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF05AF5 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0A539 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF0B995 (sub_FFF0B991) [Code_Near_Call]
;   <- 0xFFF0E4E4 (sub_FFF0E4E0) [Code_Near_Call]
;   <- 0xFFF10B67 (sub_FFF10B63) [Code_Near_Call]
;   <- 0xFFF2177E (sub_FFF21764) [Code_Near_Call]
;   <- 0xFFF253C3 (sub_FFF253A1) [Code_Near_Call]
;   <- 0xFFF257A2 (sub_FFF2571E) [Code_Near_Call]
;   <- 0xFFF268A0 (sub_FFF2688F) [Code_Near_Call]
;   <- 0xFFF35E09 (sub_FFF35D9B) [Code_Near_Call]
; ============================================================================

sub_FFF10C0D:
  ; XREF IN: 0xFFF0585C(Code_Near_Call), 0xFFF05862(Code_Near_Call), 0xFFF0599A(Code_Near_Call), 0xFFF05A54(Code_Near_Call), 0xFFF05AF5(Code_Near_Call), 0xFFF0A539(Code_Near_Call), 0xFFF0B995(Code_Near_Call), 0xFFF0E4E4(Code_Near_Call), ... (+6)
  FFF10C0D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF10C13  5A45B105          movu.b  5B1h[r4], r5
  FFF10C17  6105              cmp     #0, r5
  FFF10C19  200D              beq.b   loc_FFF10C26  ; XREF OUT: 0xFFF10C26:loc_FFF10C26
  FFF10C1B  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF10C21  DE45B104          mov.w   962h[r4], r5
  FFF10C25  0A                bra.s   loc_FFF10C2F  ; XREF OUT: 0xFFF10C2F:loc_FFF10C2F
loc_FFF10C26:
  ; XREF IN: 0xFFF10C19(Code_Near_Jump)
  FFF10C26  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10C2C  DD4522            mov.w   44h[r4], r5
loc_FFF10C2F:
  ; XREF IN: 0xFFF10C25(Code_Near_Jump)
  FFF10C2F  EF51              mov.l   r5, r1
  FFF10C31  02                rts
