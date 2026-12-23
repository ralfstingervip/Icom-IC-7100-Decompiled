; ============================================================================
; Function: sub_FFF73641
; Address:  0xFFF73641 - 0xFFF736DD (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF73722 (sub_FFF736DD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF72CBC (sub_FFF72CBC) [Code_Near_Call]
;   -> 0xFFF7704D (sub_FFF7704D) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
; ============================================================================

sub_FFF73641:
  ; XREF IN: 0xFFF73722(Code_Near_Call)
  FFF73641  6E6C              pushm   r6-r12
  FFF73643  7100EC            add     #-14h, sp, sp
  FFF73646  ED1B0D            mov.l   34h[r1], r11
  FFF73649  EF4C              mov.l   r4, r12
  FFF7364B  EDBA1E            mov.l   78h[r11], r10
  FFF7364E  EF2F              mov.l   r2, r15
  FFF73650  EDA51E            mov.l   78h[r10], r5
  FFF73653  EDA420            mov.l   80h[r10], r4
  FFF73656  FD6153            shar    r5, r3
  FFF73659  EF28              mov.l   r2, r8
  FFF7365B  FD604F            shlr    r4, r15
  FFF7365E  FF2923            add     r2, r3, r9
  FFF73661  7EA0              push.l  sp
  FFF73663  6613              mov.l   #1, r3
  FFF73665  FD6243            shll    r4, r3
  FFF73668  FF2539            add     r3, r9, r5
  FFF7366B  6015              sub     #1, r5
  FFF7366D  FD6045            shlr    r4, r5
  FFF73670  FF04F5            sub     r15, r5, r4
  FFF73673  EF12              mov.l   r1, r2
  FFF73675  EFB1              mov.l   r11, r1
  FFF73677  EFF3              mov.l   r15, r3
  FFF73679  3943F6            bsr.w   sub_FFF72CBC  ; XREF OUT: 0xFFF72CBC:sub_FFF72CBC
  FFF7367C  6240              add     #4, sp
  FFF7367E  711400            add     #0, r1, r4
  FFF73681  2807              bge.b   loc_FFF73688  ; XREF OUT: 0xFFF73688:loc_FFF73688
  FFF73683  EF41              mov.l   r4, r1
  FFF73685  3F6C0C            rtsd    #30h, r6-r12 ; '0'
loc_FFF73688:
  ; XREF IN: 0xFFF73681(Code_Near_Jump)
  FFF73688  EDA520            mov.l   80h[r10], r5
  FFF7368B  EC06              mov.l   14h+var_14[sp], r6
  FFF7368D  FD6254            shll    r5, r4
  FFF73690  6026              sub     #2, r6
  FFF73692  FD6256            shll    r5, r6
  FFF73695  FF2584            add     r8, r4, r5
  FFF73698  0689A624          add     90h[r10].l, r6
  FFF7369C  EF47              mov.l   r4, r7
  FFF7369E  4795              cmp     r9, r5
  FFF736A0  2205              bgeu.b  loc_FFF736A5  ; XREF OUT: 0xFFF736A5:loc_FFF736A5
  FFF736A2  EF59              mov.l   r5, r9
  FFF736A4  0C                bra.s   loc_FFF736A8  ; XREF OUT: 0xFFF736A8:loc_FFF736A8
loc_FFF736A5:
  ; XREF IN: 0xFFF736A0(Code_Near_Jump)
  FFF736A5  FF0789            sub     r8, r9, r7
loc_FFF736A8:
  ; XREF IN: 0xFFF736A4(Code_Near_Jump)
  FFF736A8  E3C6              mov.l   r6, [r12]
  FFF736AA  2E2A              bra.b   loc_FFF736D4  ; XREF OUT: 0xFFF736D4:loc_FFF736D4
loc_FFF736AC:
  ; XREF IN: 0xFFF736D8(Code_Near_Jump)
  FFF736AC  710F04            add     #14h+var_10, sp, r15
  FFF736AF  7EAF              push.l  r15
  FFF736B1  EDA422            mov.l   88h[r10], r4
  FFF736B4  6623              mov.l   #2, r3
  FFF736B6  EFB1              mov.l   r11, r1
  FFF736B8  EF62              mov.l   r6, r2
  FFF736BA  05933900          bsr.a   sub_FFF7704D  ; XREF OUT: 0xFFF7704D:sub_FFF7704D
  FFF736BE  6240              add     #4, sp
  FFF736C0  6101              cmp     #0, r1
  FFF736C2  210E              bne.b   loc_FFF736D0  ; XREF OUT: 0xFFF736D0:loc_FFF736D0
  FFF736C4  A80D              mov.l   14h+var_10[sp], r5
  FFF736C6  710104            add     #14h+var_10, sp, r1
  FFF736C9  F856FF            mov.l   #-1, [r5]
  FFF736CC  05213C00          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF736D0:
  ; XREF IN: 0xFFF736C2(Code_Near_Jump)
  FFF736D0  6216              add     #1, r6
  FFF736D2  6218              add     #1, r8
loc_FFF736D4:
  ; XREF IN: 0xFFF736AA(Code_Near_Jump)
  FFF736D4  EF71              mov.l   r7, r1
  FFF736D6  4798              cmp     r9, r8
  FFF736D8  23D4              bltu.b  loc_FFF736AC  ; XREF OUT: 0xFFF736AC:loc_FFF736AC
  FFF736DA  3F6C0C            rtsd    #30h, r6-r12
