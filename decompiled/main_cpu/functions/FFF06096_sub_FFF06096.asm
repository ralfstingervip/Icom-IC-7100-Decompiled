; ============================================================================
; Function: sub_FFF06096
; Address:  0xFFF06096 - 0xFFF061EB (size=341 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF068EE (sub_FFF067C5) [Code_Near_Call]
; Callees (9):
;   -> 0xFFFFC83B (sub_FFFFC83B) [Code_Near_Call]
;   -> 0xFFF42F41 (sub_FFF42F41) [Code_Near_Call]
;   -> 0xFFFFC82E (sub_FFFFC82E) [Code_Near_Call]
;   -> 0xFFF42F64 (sub_FFF42F64) [Code_Near_Call]
;   -> 0xFFFFC226 (sub_FFFFC226) [Code_Near_Call]
;   -> 0xFFF05F31 (sub_FFF05F31) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9DC82: 'RESETEXIT ERROR'
; ============================================================================

sub_FFF06096:
  ; XREF IN: 0xFFF068EE(Code_Near_Call)
  FFF06096  7100B8            add     #-48h, sp, sp
  FFF06099  FB227DDCF9FF      mov.l   #(aResetexitError+0Fh), r2; ""  ; XREF OUT: 0xFFF9DC7D
  FFF0609F  EF01              mov.l   sp, r1
  FFF060A1  6653              mov.l   #5, r3
  FFF060A3  F9042400          mov.b   #0, 48h+var_24[sp]
  FFF060A7  7F8F              smovf
  FFF060A9  FB2282DCF9FF      mov.l   #aResetexitError_0, r2; "RESETEXIT ERROR"  ; XREF OUT: 0xFFF9DC82:aResetexitError_0
  FFF060AF  710108            add     #48h+var_40, sp, r1
  FFF060B2  6653              mov.l   #5, r3
  FFF060B4  7F8F              smovf
  FFF060B6  FB2287DCF9FF      mov.l   #(aResetexitError_0+5), r2; "EXIT ERROR"  ; XREF OUT: 0xFFF9DC87
  FFF060BC  710110            add     #48h+var_38, sp, r1
  FFF060BF  6653              mov.l   #5, r3
  FFF060C1  7F8F              smovf
  FFF060C3  FB228CDCF9FF      mov.l   #(aResetexitError_0+0Ah), r2; "ERROR"  ; XREF OUT: 0xFFF9DC8C
  FFF060C9  710118            add     #48h+var_30, sp, r1
  FFF060CC  6653              mov.l   #5, r3
  FFF060CE  7F8F              smovf
  FFF060D0  6601              mov.l   #0, r1
  FFF060D2  0569670F          bsr.a   sub_FFFFC83B  ; XREF OUT: 0xFFFFC83B:sub_FFFFC83B
  FFF060D6  056BCE03          bsr.a   sub_FFF42F41  ; XREF OUT: 0xFFF42F41:sub_FFF42F41
  FFF060DA  7541FE            mov.l   #-2, r1
  FFF060DD  0551670F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF060E1  6604              mov.l   #0, r4
  FFF060E3  FF0344            sub     r4, r4, r3
  FFF060E6  A28B              mov.l   r3, 48h+var_1C[sp]
  FFF060E8  6A83              shar    #8, r3
  FFF060EA  5B31              movu.b  r3, r1
  FFF060EC  A284              mov.l   r4, 48h+var_20[sp]
  FFF060EE  0540670F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF060F2  59012F            movu.b  48h+var_19[sp], r1
  FFF060F5  A300              mov.l   sp, 48h+var_18[sp]
  FFF060F7  0537670F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF060FB  6611              mov.l   #1, r1
  FFF060FD  0531670F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF06101  7541FD            mov.l   #-3, r1
  FFF06104  052A670F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
  FFF06108  710E08            add     #48h+var_40, sp, r14
  FFF0610B  E70E0D            mov.l   r14, 48h+var_14[sp]
  FFF0610E  710E10            add     #48h+var_38, sp, r14
  FFF06111  E70E0E            mov.l   r14, 48h+var_10[sp]
  FFF06114  710E18            add     #48h+var_30, sp, r14
  FFF06117  E70E0F            mov.l   r14, 48h+var_C[sp]
  FFF0611A  710E04            add     #48h+var_44, sp, r14
  FFF0611D  E70E10            mov.l   r14, 48h+var_8[sp]
loc_FFF06120:
  ; XREF IN: 0xFFF061C6(Code_Near_Jump)
  FFF06120  0544CE03          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF06124  710120            add     #48h+var_28, sp, r1
  FFF06127  05FF600F          bsr.a   sub_FFFFC226  ; XREF OUT: 0xFFFFC226:sub_FFFFC226
  FFF0612B  6101              cmp     #0, r1
  FFF0612D  18                bne.s   loc_FFF06135  ; XREF OUT: 0xFFF06135:loc_FFF06135
  FFF0612E  590120            movu.b  48h+var_28[sp], r1
  FFF06131  05FD660F          bsr.a   sub_FFFFC82E  ; XREF OUT: 0xFFFFC82E:sub_FFFFC82E
loc_FFF06135:
  ; XREF IN: 0xFFF0612D(Code_Near_Jump)
  FFF06135  710120            add     #48h+var_28, sp, r1
  FFF06138  39F9FD            bsr.w   sub_FFF05F31  ; XREF OUT: 0xFFF05F31:sub_FFF05F31
  FFF0613B  6101              cmp     #0, r1
  FFF0613D  217E              bne.b   loc_FFF061BB  ; XREF OUT: 0xFFF061BB:loc_FFF061BB
  FFF0613F  590120            movu.b  48h+var_28[sp], r1
  FFF06142  053E610F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06146  6603              mov.l   #0, r3
  FFF06148  C70344            mov.b   r3, 48h+var_4[sp]
  FFF0614B  710401            add     #48h+var_47, sp, r4
  FFF0614E  2E0D              bra.b   loc_FFF0615B  ; XREF OUT: 0xFFF0615B:loc_FFF0615B
loc_FFF06150:
  ; XREF IN: 0xFFF0615F(Code_Near_Jump)
  FFF06150  FD3845            movu.b  [r4+], r5
  FFF06153  FE0305            mov.b   r5, [r3, sp]
  FFF06156  6213              add     #1, r3
  FFF06158  C70344            mov.b   r3, 48h+var_4[sp]
loc_FFF0615B:
  ; XREF IN: 0xFFF0614E(Code_Near_Jump)
  FFF0615B  5B33              movu.b  r3, r3
  FFF0615D  6143              cmp     #4, r3
  FFF0615F  29F1              blt.b   loc_FFF06150  ; XREF OUT: 0xFFF06150:loc_FFF06150
  FFF06161  ED0E10            mov.l   48h+var_8[sp], r14
  FFF06164  AB01              mov.l   48h+var_18[sp], r1
  FFF06166  C10E20            mov.b   48h+var_28[sp], [r14]
  FFF06169  AB0A              mov.l   48h+var_14[sp], r2
  FFF0616B  6653              mov.l   #5, r3
  FFF0616D  058E5407          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF06171  6101              cmp     #0, r1
  FFF06173  2127              bne.b   loc_FFF0619A  ; XREF OUT: 0xFFF0619A:loc_FFF0619A
  FFF06175  FB1AD007          mov.l   #7D0h, r1
  FFF06179  05BB5F0F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF0617D  7FB8              clrpsw  i
loc_FFF0617F:
  ; XREF IN: 0xFFF06184(Code_Near_Jump)
  FFF0617F  FD6A05            mvfc    psw, r5
  FFF06182  7D05              btst    #10h, r5
  FFF06184  21FB              bne.b   loc_FFF0617F  ; XREF OUT: 0xFFF0617F:loc_FFF0617F
  FFF06186  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF0618B  F859FFA5          mov.w   #-5A01h, [r5]
  FFF0618F  F859FE5A          mov.w   #5AFEh, [r5]
  FFF06193  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF06198:
  ; XREF IN: 0xFFF06198(Code_Near_Jump)
  FFF06198  2E00              bra.b   loc_FFF06198  ; XREF OUT: 0xFFF06198:loc_FFF06198
loc_FFF0619A:
  ; XREF IN: 0xFFF06173(Code_Near_Jump)
  FFF0619A  AB01              mov.l   48h+var_18[sp], r1
  FFF0619C  AB82              mov.l   48h+var_10[sp], r2
  FFF0619E  6653              mov.l   #5, r3
  FFF061A0  055B5407          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF061A4  6101              cmp     #0, r1
  FFF061A6  2040              beq.b   loc_FFF061E6  ; XREF OUT: 0xFFF061E6:loc_FFF061E6
  FFF061A8  AB01              mov.l   48h+var_18[sp], r1
  FFF061AA  AB8A              mov.l   48h+var_C[sp], r2
  FFF061AC  6653              mov.l   #5, r3
  FFF061AE  054D5407          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF061B2  6101              cmp     #0, r1
  FFF061B4  1F                bne.s   loc_FFF061BB  ; XREF OUT: 0xFFF061BB:loc_FFF061BB
  FFF061B5  F9042401          mov.b   #1, 48h+var_24[sp]
  FFF061B9  2E2D              bra.b   loc_FFF061E6  ; XREF OUT: 0xFFF061E6:loc_FFF061E6
loc_FFF061BB:
  ; XREF IN: 0xFFF0613D(Code_Near_Jump), 0xFFF061B4(Code_Near_Jump)
  FFF061BB  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF061C0  F55440            btst    #4, 40h[r5].b
  FFF061C3  FCDB52            scgeu.l r5
  FFF061C6  3B5AFF            bne.w   loc_FFF06120  ; XREF OUT: 0xFFF06120:loc_FFF06120
  FFF061C9  7FB8              clrpsw  i
loc_FFF061CB:
  ; XREF IN: 0xFFF061D0(Code_Near_Jump)
  FFF061CB  FD6A05            mvfc    psw, r5
  FFF061CE  7D05              btst    #10h, r5
  FFF061D0  21FB              bne.b   loc_FFF061CB  ; XREF OUT: 0xFFF061CB:loc_FFF061CB
  FFF061D2  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF061D7  F859FFA5          mov.w   #-5A01h, [r5]
  FFF061DB  F859FE5A          mov.w   #5AFEh, [r5]
  FFF061DF  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF061E4:
  ; XREF IN: 0xFFF061E4(Code_Near_Jump)
  FFF061E4  2E00              bra.b   loc_FFF061E4  ; XREF OUT: 0xFFF061E4:loc_FFF061E4
loc_FFF061E6:
  ; XREF IN: 0xFFF061A6(Code_Near_Jump), 0xFFF061B9(Code_Near_Jump)
  FFF061E6  590124            movu.b  48h+var_24[sp], r1
  FFF061E9  6712              rtsd    #12h
