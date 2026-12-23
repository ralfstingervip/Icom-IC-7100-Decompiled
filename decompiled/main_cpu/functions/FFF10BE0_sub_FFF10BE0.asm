; ============================================================================
; Function: sub_FFF10BE0
; Address:  0xFFF10BE0 - 0xFFF10C0D (size=45 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF058D5 (sub_FFF058BA) [Code_Near_Call]
;   <- 0xFFF05ABE (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF0A596 (sub_FFF0A529) [Code_Near_Call]
;   <- 0xFFF10BD0 (sub_FFF10B63) [Code_Near_Call]
;   <- 0xFFF21797 (sub_FFF21795) [Code_Near_Call]
; ============================================================================

sub_FFF10BE0:
  ; XREF IN: 0xFFF058D5(Code_Near_Call), 0xFFF05ABE(Code_Near_Call), 0xFFF0A596(Code_Near_Call), 0xFFF10BD0(Code_Near_Call), 0xFFF21797(Code_Near_Call)
  FFF10BE0  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF10BE6  5A45B105          movu.b  5B1h[r4], r5
  FFF10BEA  6105              cmp     #0, r5
  FFF10BEC  200D              beq.b   loc_FFF10BF9  ; XREF OUT: 0xFFF10BF9:loc_FFF10BF9
  FFF10BEE  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF10BF4  DB41B104          mov.w   r1, 962h[r4]
  FFF10BF8  0A                bra.s   loc_FFF10C02  ; XREF OUT: 0xFFF10C02:loc_FFF10C02
loc_FFF10BF9:
  ; XREF IN: 0xFFF10BEC(Code_Near_Jump)
  FFF10BF9  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10BFF  D75122            mov.w   r1, 44h[r5]
loc_FFF10C02:
  ; XREF IN: 0xFFF10BF8(Code_Near_Jump)
  FFF10C02  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF10C08  F057              bset    #7, [r5].b
  FFF10C0A  F054              bset    #4, [r5].b
  FFF10C0C  02                rts
