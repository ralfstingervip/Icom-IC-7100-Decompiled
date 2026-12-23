; ============================================================================
; Function: sub_FFF0D4AC
; Address:  0xFFF0D4AC - 0xFFF0D4B4 (size=134 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0D562 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF06BB6 (sub_FFF06BB6) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF06B44 (sub_FFF06B44) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF06A88 (sub_FFF06A88) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF06B8E (sub_FFF06B8E) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0D4AC..0xFFF0D4B4 ---
sub_FFF0D4AC:
  ; XREF IN: 0xFFF0D562(Code_Near_Call)
  FFF0D4AC  5B11              movu.b  r1, r1
  FFF0D4AE  5B22              movu.b  r2, r2
  FFF0D4B0  04942703          bra.a   loc_FFF3FC44  ; XREF OUT: 0xFFF3FC44:loc_FFF3FC44
; --- Chunk 0xFFF3FC44..0xFFF3FCC2 ---
loc_FFF3FC44:
  ; XREF IN: 0xFFF0D4B0(Code_Near_Jump)
  FFF3FC44  6E6C              pushm   r6-r12
  FFF3FC46  7100DC            add     #-24h, sp, sp
  FFF3FC49  EF17              mov.l   r1, r7
  FFF3FC4B  EF2C              mov.l   r2, r12
  FFF3FC4D  6609              mov.l   #0, r9
  FFF3FC4F  66DB              mov.l   #0Dh, r11
loc_FFF3FC51:
  ; XREF IN: 0xFFF3FCBB(Code_Near_Jump)
  FFF3FC51  6608              mov.l   #0, r8
loc_FFF3FC53:
  ; XREF IN: 0xFFF3FCB5(Code_Near_Jump)
  FFF3FC53  EF91              mov.l   r9, r1
  FFF3FC55  EF82              mov.l   r8, r2
  FFF3FC57  055F6FFC          bsr.a   sub_FFF06BB6  ; XREF OUT: 0xFFF06BB6:sub_FFF06BB6
  FFF3FC5B  EF02              mov.l   sp, r2
  FFF3FC5D  754324            mov.l   #24h, r3 ; '$'
  FFF3FC60  EF1A              mov.l   r1, r10
  FFF3FC62  054C79FD          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF3FC66  EC01              mov.l   40h+var_40[sp], r1
  FFF3FC68  6606              mov.l   #0, r6
  FFF3FC6A  05DA6EFC          bsr.a   sub_FFF06B44  ; XREF OUT: 0xFFF06B44:sub_FFF06B44
  FFF3FC6E  4719              cmp     r1, r9
  FFF3FC70  200C              beq.b   loc_FFF3FC7C  ; XREF OUT: 0xFFF3FC7C:loc_FFF3FC7C
  FFF3FC72  5BCC              movu.b  r12, r12
  FFF3FC74  610C              cmp     #0, r12
  FFF3FC76  200F              beq.b   loc_FFF3FC85  ; XREF OUT: 0xFFF3FC85:loc_FFF3FC85
  FFF3FC78  6607              mov.l   #0, r7
  FFF3FC7A  2E37              bra.b   loc_FFF3FCB1  ; XREF OUT: 0xFFF3FCB1:loc_FFF3FCB1
loc_FFF3FC7C:
  ; XREF IN: 0xFFF3FC70(Code_Near_Jump)
  FFF3FC7C  EC01              mov.l   40h+var_40[sp], r1
  FFF3FC7E  05C2E8FC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3FC82  7C71              btst    #7, r1
  FFF3FC84  13                beq.s   loc_FFF3FC87  ; XREF OUT: 0xFFF3FC87:loc_FFF3FC87
loc_FFF3FC85:
  ; XREF IN: 0xFFF3FC76(Code_Near_Jump)
  FFF3FC85  6616              mov.l   #1, r6
loc_FFF3FC87:
  ; XREF IN: 0xFFF3FC84(Code_Near_Jump)
  FFF3FC87  5B77              movu.b  r7, r7
  FFF3FC89  6107              cmp     #0, r7
  FFF3FC8B  2026              beq.b   loc_FFF3FCB1  ; XREF OUT: 0xFFF3FCB1:loc_FFF3FCB1
  FFF3FC8D  6106              cmp     #0, r6
  FFF3FC8F  2022              beq.b   loc_FFF3FCB1  ; XREF OUT: 0xFFF3FCB1:loc_FFF3FCB1
  FFF3FC91  EF92              mov.l   r9, r2
  FFF3FC93  EF83              mov.l   r8, r3
  FFF3FC95  EF01              mov.l   sp, r1
  FFF3FC97  05F16DFC          bsr.a   sub_FFF06A88  ; XREF OUT: 0xFFF06A88:sub_FFF06A88
  FFF3FC9B  EF02              mov.l   sp, r2
  FFF3FC9D  754324            mov.l   #24h, r3 ; '$'
  FFF3FCA0  EFA1              mov.l   r10, r1
  FFF3FCA2  05AB78FD          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF3FCA6  EF91              mov.l   r9, r1
  FFF3FCA8  05E66EFC          bsr.a   sub_FFF06B8E  ; XREF OUT: 0xFFF06B8E:sub_FFF06B8E
  FFF3FCAC  6101              cmp     #0, r1
  FFF3FCAE  1B                bne.s   loc_FFF3FCB1  ; XREF OUT: 0xFFF3FCB1:loc_FFF3FCB1
  FFF3FCAF  6617              mov.l   #1, r7
loc_FFF3FCB1:
  ; XREF IN: 0xFFF3FC7A(Code_Near_Jump), 0xFFF3FC8B(Code_Near_Jump), 0xFFF3FC8F(Code_Near_Jump), 0xFFF3FCAE(Code_Near_Jump)
  FFF3FCB1  6218              add     #1, r8
  FFF3FCB3  6128              cmp     #2, r8
  FFF3FCB5  2B9E              ble.b   loc_FFF3FC53  ; XREF OUT: 0xFFF3FC53:loc_FFF3FC53
  FFF3FCB7  6219              add     #1, r9
  FFF3FCB9  601B              sub     #1, r11
  FFF3FCBB  2196              bne.b   loc_FFF3FC51  ; XREF OUT: 0xFFF3FC51:loc_FFF3FC51
  FFF3FCBD  EF71              mov.l   r7, r1
  FFF3FCBF  3F6C10            rtsd    #40h, r6-r12 ; '@'
