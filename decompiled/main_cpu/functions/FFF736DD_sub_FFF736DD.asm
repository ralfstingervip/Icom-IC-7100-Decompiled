; ============================================================================
; Function: sub_FFF736DD
; Address:  0xFFF736DD - 0xFFF737F4 (size=279 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7385B (sub_FFF737F4) [Code_Near_Call]
;   <- 0xFFF73946 (sub_FFF738C0) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF7355F (sub_FFF7355F) [Code_Near_Call]
;   -> 0xFFF73641 (sub_FFF73641) [Code_Near_Call]
;   -> 0xFFF77B49 (sub_FFF77B49) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF7302B (sub_FFF7302B) [Code_Near_Call]
;   -> 0xFFF725A8 (sub_FFF725A8) [Code_Near_Call]
; ============================================================================

sub_FFF736DD:
  ; XREF IN: 0xFFF7385B(Code_Near_Call), 0xFFF73946(Code_Near_Call)
  FFF736DD  6E6D              pushm   r6-r13
  FFF736DF  6080              sub     #8, sp
  FFF736E1  AB1F              mov.l   34h[r1], r7
  FFF736E3  EF4F              mov.l   r4, r15
  FFF736E5  ED791E            mov.l   78h[r7], r9
  FFF736E8  EF26              mov.l   r2, r6
  FFF736EA  ED9521            mov.l   84h[r9], r5
  FFF736ED  ED941D            mov.l   74h[r9], r4
  FFF736F0  06891505          add     14h[r1].l, r5
  FFF736F4  715DFF            add     #-1, r5, r13
  FFF736F7  ED9520            mov.l   80h[r9], r5
  FFF736FA  FD604D            shlr    r4, r13
  FFF736FD  FD6052            shlr    r5, r2
  FFF73700  EF3A              mov.l   r3, r10
  FFF73702  EF18              mov.l   r1, r8
  FFF73704  A00A              mov.l   r2, 8+var_4[sp]
  FFF73706  EF04              mov.l   sp, r4
  FFF73708  47D2              cmp     r13, r2
  FFF7370A  2212              bgeu.b  loc_FFF7371C  ; XREF OUT: 0xFFF7371C:loc_FFF7371C
  FFF7370C  7EA4              push.l  r4
  FFF7370E  AB04              mov.l   0Ch+arg_0[sp], r4
  FFF73710  EF81              mov.l   r8, r1
  FFF73712  EF62              mov.l   r6, r2
  FFF73714  EFF3              mov.l   r15, r3
  FFF73716  3949FE            bsr.w   sub_FFF7355F  ; XREF OUT: 0xFFF7355F:sub_FFF7355F
  FFF73719  6240              add     #4, sp
  FFF7371B  0A                bra.s   loc_FFF73725  ; XREF OUT: 0xFFF73725:loc_FFF73725
loc_FFF7371C:
  ; XREF IN: 0xFFF7370A(Code_Near_Jump)
  FFF7371C  EF81              mov.l   r8, r1
  FFF7371E  EF62              mov.l   r6, r2
  FFF73720  EFF3              mov.l   r15, r3
  FFF73722  391FFF            bsr.w   sub_FFF73641  ; XREF OUT: 0xFFF73641:sub_FFF73641
loc_FFF73725:
  ; XREF IN: 0xFFF7371B(Code_Near_Jump)
  FFF73725  EF1B              mov.l   r1, r11
  FFF73727  6101              cmp     #0, r1
  FFF73729  2A05              bgt.b   loc_FFF7372E  ; XREF OUT: 0xFFF7372E:loc_FFF7372E
  FFF7372B  38C400            bra.w   loc_FFF737EF  ; XREF OUT: 0xFFF737EF:loc_FFF737EF
loc_FFF7372E:
  ; XREF IN: 0xFFF73729(Code_Near_Jump)
  FFF7372E  ED951E            mov.l   78h[r9], r5
  FFF73731  EFBC              mov.l   r11, r12
  FFF73733  06819526          sub     98h[r9].l, r5
  FFF73737  FD625C            shll    r5, r12
  FFF7373A  6625              mov.l   #2, r5
  FFF7373C  7EA5              push.l  r5
  FFF7373E  AB05              mov.l   0Ch+arg_0[sp], r5
  FFF73740  7EA5              push.l  r5
  FFF73742  A882              mov.l   10h+var_8[sp], r2
  FFF73744  EFA3              mov.l   r10, r3
  FFF73746  EF71              mov.l   r7, r1
  FFF73748  EFC4              mov.l   r12, r4
  FFF7374A  05FF4300          bsr.a   sub_FFF77B49  ; XREF OUT: 0xFFF77B49:sub_FFF77B49
  FFF7374E  6280              add     #8, sp
  FFF73750  AA8D              mov.l   8+arg_0[sp], r5
  FFF73752  EF1A              mov.l   r1, r10
  FFF73754  7C15              btst    #1, r5
  FFF73756  3A8A00            beq.w   loc_FFF737E0  ; XREF OUT: 0xFFF737E0:loc_FFF737E0
  FFF73759  71811C            add     #1Ch, r8, r1
  FFF7375C  05556E00          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF73760  E5880708          mov.l   1Ch[r8], 20h[r8]
  FFF73764  5D8501            movu.w  2[r8], r5
  FFF73767  EF63              mov.l   r6, r3
  FFF73769  65E5              or      #0Eh, r5
  FFF7376B  D78501            mov.w   r5, 2[r8]
  FFF7376E  ED951E            mov.l   78h[r9], r5
  FFF73771  6604              mov.l   #0, r4
  FFF73773  FD6253            shll    r5, r3
  FFF73776  610A              cmp     #0, r10
  FFF73778  2B0A              ble.b   loc_FFF73782  ; XREF OUT: 0xFFF73782:loc_FFF73782
  FFF7377A  ED9526            mov.l   98h[r9], r5
  FFF7377D  EFA4              mov.l   r10, r4
  FFF7377F  FD6254            shll    r5, r4
loc_FFF73782:
  ; XREF IN: 0xFFF73778(Code_Near_Jump)
  FFF73782  ED8505            mov.l   14h[r8], r5
  FFF73785  4B43              add     r4, r3
  FFF73787  FC1335            max     r3, r5
  FFF7378A  E78505            mov.l   r5, 14h[r8]
  FFF7378D  06850D01          cmp     8+var_4[sp].l, r13
  FFF73791  244F              bgtu.b  loc_FFF737E0  ; XREF OUT: 0xFFF737E0:loc_FFF737E0
  FFF73793  47CA              cmp     r12, r10
  FFF73795  204B              beq.b   loc_FFF737E0  ; XREF OUT: 0xFFF737E0:loc_FFF737E0
  FFF73797  ED9220            mov.l   80h[r9], r2
  FFF7379A  6614              mov.l   #1, r4
  FFF7379C  ED9521            mov.l   84h[r9], r5
  FFF7379F  4BB6              add     r11, r6
  FFF737A1  FD6224            shll    r2, r4
  FFF737A4  FF2764            add     r6, r4, r7
  FFF737A7  FF2653            add     r5, r3, r6
  FFF737AA  ED941D            mov.l   74h[r9], r4
  FFF737AD  6017              sub     #1, r7
  FFF737AF  6016              sub     #1, r6
  FFF737B1  FD6027            shlr    r2, r7
  FFF737B4  FD6046            shlr    r4, r6
  FFF737B7  4776              cmp     r7, r6
  FFF737B9  2227              bgeu.b  loc_FFF737E0  ; XREF OUT: 0xFFF737E0:loc_FFF737E0
  FFF737BB  EC04              mov.l   8+var_8[sp], r4
  FFF737BD  FF0367            sub     r6, r7, r3
  FFF737C0  06819424          sub     90h[r9].l, r4
  FFF737C4  A80F              mov.l   8+var_4[sp], r7
  FFF737C6  FD6024            shlr    r2, r4
  FFF737C9  FF0576            sub     r7, r6, r5
  FFF737CC  FF2245            add     r4, r5, r2
  FFF737CF  6222              add     #2, r2
  FFF737D1  EF81              mov.l   r8, r1
  FFF737D3  EF64              mov.l   r6, r4
  FFF737D5  3956F8            bsr.w   sub_FFF7302B  ; XREF OUT: 0xFFF7302B:sub_FFF7302B
  FFF737D8  6106              cmp     #0, r6
  FFF737DA  1E                bne.s   loc_FFF737E0  ; XREF OUT: 0xFFF737E0:loc_FFF737E0
  FFF737DB  EF81              mov.l   r8, r1
  FFF737DD  39CBED            bsr.w   sub_FFF725A8  ; XREF OUT: 0xFFF725A8:sub_FFF725A8
loc_FFF737E0:
  ; XREF IN: 0xFFF73756(Code_Near_Jump), 0xFFF73791(Code_Near_Jump), 0xFFF73795(Code_Near_Jump), 0xFFF737B9(Code_Near_Jump), 0xFFF737DA(Code_Near_Jump)
  FFF737E0  610A              cmp     #0, r10
  FFF737E2  2908              blt.b   loc_FFF737EA  ; XREF OUT: 0xFFF737EA:loc_FFF737EA
  FFF737E4  ED9526            mov.l   98h[r9], r5
  FFF737E7  FD625A            shll    r5, r10
loc_FFF737EA:
  ; XREF IN: 0xFFF737E2(Code_Near_Jump)
  FFF737EA  EFA1              mov.l   r10, r1
  FFF737EC  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF737EF:
  ; XREF IN: 0xFFF7372B(Code_Near_Jump)
  FFF737EF  EFB1              mov.l   r11, r1
  FFF737F1  3F6D0A            rtsd    #28h, r6-r13
