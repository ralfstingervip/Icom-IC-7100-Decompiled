; ============================================================================
; Function: sub_FFF0FE8B
; Address:  0xFFF0FE8B - 0xFFF0FED0 (size=69 bytes, chunks=1)
; Callers (21):
;   <- 0xFFF0FCA3 (sub_FFF0FC3C) [Code_Near_Call]
;   <- 0xFFF0FF50 (sub_FFF0FF15) [Code_Near_Call]
;   <- 0xFFF0FF9C (sub_FFF0FF68) [Code_Near_Call]
;   <- 0xFFF10049 (sub_FFF10000) [Code_Near_Call]
;   <- 0xFFF100C1 (sub_FFF10061) [Code_Near_Call]
;   <- 0xFFF1015D (sub_FFF100DD) [Code_Near_Call]
;   <- 0xFFF101BE (sub_FFF1017A) [Code_Near_Call]
;   <- 0xFFF1023A (sub_FFF101CE) [Code_Near_Call]
;   <- 0xFFF102D8 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF105A4 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF105EE (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF10634 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF106AB (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF106D5 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF10719 (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF1074B (sub_FFF104E2) [Code_Near_Call]
;   <- 0xFFF109E3 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10A1A (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10A6B (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10A9C (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF2C3E8 (sub_FFF2C2D2) [Code_Near_Call]
; ============================================================================

sub_FFF0FE8B:
  ; XREF IN: 0xFFF0FCA3(Code_Near_Call), 0xFFF0FF50(Code_Near_Call), 0xFFF0FF9C(Code_Near_Call), 0xFFF10049(Code_Near_Call), 0xFFF100C1(Code_Near_Call), 0xFFF1015D(Code_Near_Call), 0xFFF101BE(Code_Near_Call), 0xFFF1023A(Code_Near_Call), ... (+13)
  FFF0FE8B  7EA6              push.l  r6
  FFF0FE8D  B205              movu.b  arg_0[sp], r5
  FFF0FE8F  EF16              mov.l   r1, r6
  FFF0FE91  5B2F              movu.b  r2, r15
  FFF0FE93  5B31              movu.b  r3, r1
  FFF0FE95  EF43              mov.l   r4, r3
  FFF0FE97  5864              movu.b  [r6], r4
  FFF0FE99  6105              cmp     #0, r5
  FFF0FE9B  2016              beq.b   loc_FFF0FEB1  ; XREF OUT: 0xFFF0FEB1:loc_FFF0FEB1
  FFF0FE9D  4B43              add     r4, r3
  FFF0FE9F  5B32              movu.b  r3, r2
  FFF0FEA1  EF23              mov.l   r2, r3
  FFF0FEA3  4742              cmp     r4, r2
  FFF0FEA5  2906              blt.b   loc_FFF0FEAB  ; XREF OUT: 0xFFF0FEAB:loc_FFF0FEAB
  FFF0FEA7  4713              cmp     r1, r3
  FFF0FEA9  2B1B              ble.b   loc_FFF0FEC4  ; XREF OUT: 0xFFF0FEC4:loc_FFF0FEC4
loc_FFF0FEAB:
  ; XREF IN: 0xFFF0FEA5(Code_Near_Jump)
  FFF0FEAB  EF12              mov.l   r1, r2
  FFF0FEAD  EF13              mov.l   r1, r3
  FFF0FEAF  2E15              bra.b   loc_FFF0FEC4  ; XREF OUT: 0xFFF0FEC4:loc_FFF0FEC4
loc_FFF0FEB1:
  ; XREF IN: 0xFFF0FE9B(Code_Near_Jump)
  FFF0FEB1  FF0234            sub     r3, r4, r2
  FFF0FEB4  5B22              movu.b  r2, r2
  FFF0FEB6  EF23              mov.l   r2, r3
  FFF0FEB8  4742              cmp     r4, r2
  FFF0FEBA  2A06              bgt.b   loc_FFF0FEC0  ; XREF OUT: 0xFFF0FEC0:loc_FFF0FEC0
  FFF0FEBC  47F3              cmp     r15, r3
  FFF0FEBE  2806              bge.b   loc_FFF0FEC4  ; XREF OUT: 0xFFF0FEC4:loc_FFF0FEC4
loc_FFF0FEC0:
  ; XREF IN: 0xFFF0FEBA(Code_Near_Jump)
  FFF0FEC0  EFF2              mov.l   r15, r2
  FFF0FEC2  EFF3              mov.l   r15, r3
loc_FFF0FEC4:
  ; XREF IN: 0xFFF0FEA9(Code_Near_Jump), 0xFFF0FEAF(Code_Near_Jump), 0xFFF0FEBE(Code_Near_Jump)
  FFF0FEC4  6601              mov.l   #0, r1
  FFF0FEC6  4743              cmp     r4, r3
  FFF0FEC8  15                beq.s   loc_FFF0FECD  ; XREF OUT: 0xFFF0FECD:loc_FFF0FECD
  FFF0FEC9  C362              mov.b   r2, [r6]
  FFF0FECB  6611              mov.l   #1, r1
loc_FFF0FECD:
  ; XREF IN: 0xFFF0FEC8(Code_Near_Jump)
  FFF0FECD  3F6601            rtsd    #4, r6-r6
