; ============================================================================
; Function: sub_FFF6BFEE
; Address:  0xFFF6BFEE - 0xFFF6C040 (size=82 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6C080 (sub_FFF6C040) [Code_Near_Call]
;   <- 0xFFF6C0CA (sub_FFF6C08A) [Code_Near_Call]
;   <- 0xFFF6C674 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C878 (sub_FFF6C83B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1B4B4 (sub_FFF1B4B4) [Code_Near_Call]
; ============================================================================

sub_FFF6BFEE:
  ; XREF IN: 0xFFF6C080(Code_Near_Call), 0xFFF6C0CA(Code_Near_Call), 0xFFF6C674(Code_Near_Call), 0xFFF6C878(Code_Near_Call)
  FFF6BFEE  6E68              pushm   r6-r8
  FFF6BFF0  60C0              sub     #0Ch, sp
  FFF6BFF2  EF18              mov.l   r1, r8
  FFF6BFF4  EF36              mov.l   r3, r6
  FFF6BFF6  6601              mov.l   #0, r1
  FFF6BFF8  6102              cmp     #0, r2
  FFF6BFFA  1F                bne.s   loc_FFF6C001  ; XREF OUT: 0xFFF6C001:loc_FFF6C001
  FFF6BFFB  5B44              movu.b  r4, r4
  FFF6BFFD  6114              cmp     #1, r4
  FFF6BFFF  213C              bne.b   loc_FFF6C03B  ; XREF OUT: 0xFFF6C03B:loc_FFF6C03B
loc_FFF6C001:
  ; XREF IN: 0xFFF6BFFA(Code_Near_Jump)
  FFF6C001  EF01              mov.l   sp, r1
  FFF6C003  05B1F4FA          bsr.a   sub_FFF1B4B4  ; XREF OUT: 0xFFF1B4B4:sub_FFF1B4B4
  FFF6C007  6604              mov.l   #0, r4
loc_FFF6C009:
  ; XREF IN: 0xFFF6C01C(Code_Near_Jump)
  FFF6C009  FF2204            add     sp, r4, r2
  FFF6C00C  5825              movu.b  [r2], r5
  FFF6C00E  755520            cmp     #20h, r5 ; ' '
  FFF6C011  210D              bne.b   loc_FFF6C01E  ; XREF OUT: 0xFFF6C01E:loc_FFF6C01E
  FFF6C013  6214              add     #1, r4
  FFF6C015  5B44              movu.b  r4, r4
  FFF6C017  FF2204            add     sp, r4, r2
  FFF6C01A  6134              cmp     #3, r4
  FFF6C01C  23ED              bltu.b  loc_FFF6C009  ; XREF OUT: 0xFFF6C009:loc_FFF6C009
loc_FFF6C01E:
  ; XREF IN: 0xFFF6C011(Code_Near_Jump)
  FFF6C01E  6645              mov.l   #4, r5
  FFF6C020  4345              sub     r4, r5
  FFF6C022  5B57              movu.b  r5, r7
  FFF6C024  EF81              mov.l   r8, r1
  FFF6C026  EF73              mov.l   r7, r3
  FFF6C028  7F8F              smovf
  FFF6C02A  4B78              add     r7, r8
  FFF6C02C  C386              mov.b   r6, [r8]
  FFF6C02E  718101            add     #1, r8, r1
  FFF6C031  710204            add     #0Ch+var_8, sp, r2
  FFF6C034  6663              mov.l   #6, r3
  FFF6C036  7F8F              smovf
  FFF6C038  717107            add     #7, r7, r1
loc_FFF6C03B:
  ; XREF IN: 0xFFF6BFFF(Code_Near_Jump)
  FFF6C03B  5B11              movu.b  r1, r1
  FFF6C03D  3F6806            rtsd    #18h, r6-r8
