; ============================================================================
; Function: sub_FFF6129E
; Address:  0xFFF6129E - 0xFFF61315 (size=119 bytes, chunks=1)
; Callers (26):
;   <- 0xFFF61338 (sub_FFF61315) [Code_Near_Call]
;   <- 0xFFF61360 (sub_FFF6133D) [Code_Near_Call]
;   <- 0xFFF61388 (sub_FFF61365) [Code_Near_Call]
;   <- 0xFFF613B0 (sub_FFF6138D) [Code_Near_Call]
;   <- 0xFFF613D8 (sub_FFF613B5) [Code_Near_Call]
;   <- 0xFFF61400 (sub_FFF613DD) [Code_Near_Call]
;   <- 0xFFF61428 (sub_FFF61405) [Code_Near_Call]
;   <- 0xFFF61471 (sub_FFF6142D) [Code_Near_Call]
;   <- 0xFFF61499 (sub_FFF61476) [Code_Near_Call]
;   <- 0xFFF614C1 (sub_FFF6149E) [Code_Near_Call]
;   <- 0xFFF614E9 (sub_FFF614C6) [Code_Near_Call]
;   <- 0xFFF61511 (sub_FFF614EE) [Code_Near_Call]
;   <- 0xFFF61539 (sub_FFF61516) [Code_Near_Call]
;   <- 0xFFF61561 (sub_FFF6153E) [Code_Near_Call]
;   <- 0xFFF61589 (sub_FFF61566) [Code_Near_Call]
;   <- 0xFFF615B1 (sub_FFF6158E) [Code_Near_Call]
;   <- 0xFFF615D9 (sub_FFF615B6) [Code_Near_Call]
;   <- 0xFFF61601 (sub_FFF615DE) [Code_Near_Call]
;   <- 0xFFF61629 (sub_FFF61606) [Code_Near_Call]
;   <- 0xFFF61651 (sub_FFF6162E) [Code_Near_Call]
;   <- 0xFFF61679 (sub_FFF61656) [Code_Near_Call]
;   <- 0xFFF616A1 (sub_FFF6167E) [Code_Near_Call]
;   <- 0xFFF616C9 (sub_FFF616A6) [Code_Near_Call]
;   <- 0xFFF616F1 (sub_FFF616CE) [Code_Near_Call]
;   <- 0xFFF61719 (sub_FFF616F6) [Code_Near_Call]
;   <- 0xFFF61741 (sub_FFF6171E) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF5F8CD (sub_FFF5F8CD) [Code_Near_Call]
;   -> 0xFFF0065F (sub_FFF0065F) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
; ============================================================================

sub_FFF6129E:
  ; XREF IN: 0xFFF61338(Code_Near_Call), 0xFFF61360(Code_Near_Call), 0xFFF61388(Code_Near_Call), 0xFFF613B0(Code_Near_Call), 0xFFF613D8(Code_Near_Call), 0xFFF61400(Code_Near_Call), 0xFFF61428(Code_Near_Call), 0xFFF61471(Code_Near_Call), ... (+18)
  FFF6129E  6E67              pushm   r6-r7
  FFF612A0  60C0              sub     #0Ch, sp
  FFF612A2  A985              mov.l   0Ch+arg_0[sp], r5
  FFF612A4  E305              mov.l   r5, 0Ch+var_C[sp]
  FFF612A6  7FB8              clrpsw  i
loc_FFF612A8:
  ; XREF IN: 0xFFF612AD(Code_Near_Jump)
  FFF612A8  FD6A05            mvfc    psw, r5
  FFF612AB  7D05              btst    #10h, r5
  FFF612AD  21FB              bne.b   loc_FFF612A8  ; XREF OUT: 0xFFF612A8:loc_FFF612A8
  FFF612AF  FB22A0170000      mov.l   #byte_17A0, r2  ; XREF OUT: 0x000017A0:byte_17A0
  FFF612B5  EC24              mov.l   [r2], r4
  FFF612B7  EC25              mov.l   [r2], r5
  FFF612B9  72550001          add     #100h, r5, r5
  FFF612BD  069404            or      [sp].l, r4
  FFF612C0  E325              mov.l   r5, [r2]
  FFF612C2  EC25              mov.l   [r2], r5
  FFF612C4  A00C              mov.l   r4, 0Ch+var_8[sp]
  FFF612C6  740500FFFF7F      cmp     #7FFFFF00h, r5
  FFF612CC  2B06              ble.b   loc_FFF612D2  ; XREF OUT: 0xFFF612D2:loc_FFF612D2
  FFF612CE  F82A0001          mov.l   #100h, [r2]
loc_FFF612D2:
  ; XREF IN: 0xFFF612CC(Code_Near_Jump)
  FFF612D2  7FA8              setpsw  i
  FFF612D4  A80C              mov.l   0Ch+var_8[sp], r4
  FFF612D6  6641              mov.l   #4, r1
  FFF612D8  A18C              mov.l   r4, 0Ch+arg_4[sp]
  FFF612DA  05B2F3F9          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF612DE  6606              mov.l   #0, r6
  FFF612E0  710718            add     #0Ch+arg_0, sp, r7
loc_FFF612E3:
  ; XREF IN: 0xFFF612F5(Code_Near_Jump)
  FFF612E3  5871              movu.b  [r7], r1
  FFF612E5  39E8E5            bsr.w   sub_FFF5F8CD  ; XREF OUT: 0xFFF5F8CD:sub_FFF5F8CD
  FFF612E8  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF612EA  6101              cmp     #0, r1
  FFF612EC  201E              beq.b   loc_FFF6130A  ; XREF OUT: 0xFFF6130A:loc_FFF6130A
  FFF612EE  6216              add     #1, r6
  FFF612F0  6217              add     #1, r7
  FFF612F2  755630            cmp     #30h, r6 ; '0'
  FFF612F5  23EE              bltu.b  loc_FFF612E3  ; XREF OUT: 0xFFF612E3:loc_FFF612E3
  FFF612F7  EC02              mov.l   0Ch+var_C[sp], r2
  FFF612F9  6611              mov.l   #1, r1
  FFF612FB  0564F3F9          bsr.a   sub_FFF0065F  ; XREF OUT: 0xFFF0065F:sub_FFF0065F
  FFF612FF  6641              mov.l   #4, r1
  FFF61301  054FF3F9          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF61305  A809              mov.l   0Ch+var_8[sp], r1
  FFF61307  3F6705            rtsd    #14h, r6-r7
loc_FFF6130A:
  ; XREF IN: 0xFFF612EC(Code_Near_Jump)
  FFF6130A  6641              mov.l   #4, r1
  FFF6130C  0544F3F9          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF61310  6621              mov.l   #2, r1
  FFF61312  3F6705            rtsd    #14h, r6-r7
