; ============================================================================
; Function: boot_reset
; Address:  0xFFFFC586 - 0xFFFFC651 (size=203 bytes, chunks=1)
; Callers (2):
;   <- 0xFFFFC782 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFFFFC (non-func) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFFFC575 (sub_FFFFC575) [Code_Near_Call]
;   -> 0xFFFFE037 (sub_FFFFE037) [Code_Near_Call]
;   -> 0xFFFFC651 (sub_FFFFC651) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Jump]
; Strings referenced (2):
;   0xFFFFC031: 'X.XX-EXX'
;   0xFFFFC03A: 'X.XX-XXX'
; ============================================================================

boot_reset:
  ; XREF IN: 0xFFFFFFFC(Code_Near_Jump)
  FFFFC586  7FB8              clrpsw  i
loc_FFFFC588:
  ; XREF IN: 0xFFFFC58D(Code_Near_Jump)
  FFFFC588  FD6A05            mvfc    psw, r5
  FFFFC58B  7D05              btst    #10h, r5
  FFFFC58D  21FB              bne.b   loc_FFFFC588  ; XREF OUT: 0xFFFFC588:loc_FFFFC588
  FFFFC58F  FB5E000002        mov.l   #20000h, r5
  FFFFC594  FD685A            mvtc    r5, isp
  FFFFC597  FB5280FBFFFF      mov.l   #boot_intvec_000, r5; BE32 -> 0xFFFFC865  ; XREF OUT: 0xFFFFFB80:boot_intvec_000
  FFFFC59D  FD685C            mvtc    r5, intb
  FFFFC5A0  FB5E000008        mov.l   #SYSTEM_BASE, r5  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFFFC5A5  F9520800018201    mov.l   #1820100h, 20h[r5]
  FFFFC5AC  F95604FF          mov.l   #-1, 10h[r5]
  FFFFC5B0  F95605FF          mov.l   #-1, 14h[r5]
  FFFFC5B4  F95E060000FF      mov.l   #byte_FFFF0000, 18h[r5]  ; XREF OUT: 0xFFFF0000:byte_FFFF0000
  FFFFC5BA  39BBFF            bsr.w   sub_FFFFC575  ; XREF OUT: 0xFFFFC575:sub_FFFFC575
  FFFFC5BD  6101              cmp     #0, r1
  FFFFC5BF  10                beq.s   loc_FFFFC5C7  ; XREF OUT: 0xFFFFC5C7:loc_FFFFC5C7
  FFFFC5C0  05771A00          bsr.a   sub_FFFFE037  ; XREF OUT: 0xFFFFE037:sub_FFFFE037
  FFFFC5C4  398D00            bsr.w   sub_FFFFC651  ; XREF OUT: 0xFFFFC651:sub_FFFFC651
loc_FFFFC5C7:
  ; XREF IN: 0xFFFFC5BF(Code_Near_Jump)
  FFFFC5C7  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFC5CD  EC45              mov.l   [r4], r5
  FFFFC5CF  AFDC              mov.l   7Ch[r5], r4
  FFFFC5D1  7F04              jmp     r4
loc_FFFFC5D3:
  ; XREF IN: 0xFFFFC782(Code_Near_Call)
  FFFFC5D3  6E68              pushm   r6-r8
  FFFFC5D5  6687              mov.l   #8, r7
  FFFFC5D7  FB6231C0FFFF      mov.l   #aXXxExx, r6; "X.XX-EXX"  ; XREF OUT: 0xFFFFC031:aXXxExx
loc_FFFFC5DD:
  ; XREF IN: 0xFFFFC5E5(Code_Near_Jump)
  FFFFC5DD  FD3861            movu.b  [r6+], r1
  FFFFC5E0  39A0FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC5E3  6017              sub     #1, r7
  FFFFC5E5  21F8              bne.b   loc_FFFFC5DD  ; XREF OUT: 0xFFFFC5DD:loc_FFFFC5DD
  FFFFC5E7  FB723AC0FFFF      mov.l   #aXXxXxx, r7; "X.XX-XXX"  ; XREF OUT: 0xFFFFC03A:aXXxXxx
  FFFFC5ED  EF76              mov.l   r7, r6
  FFFFC5EF  6688              mov.l   #8, r8
loc_FFFFC5F1:
  ; XREF IN: 0xFFFFC5F9(Code_Near_Jump)
  FFFFC5F1  FD3861            movu.b  [r6+], r1
  FFFFC5F4  398CFC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC5F7  6018              sub     #1, r8
  FFFFC5F9  21F8              bne.b   loc_FFFFC5F1  ; XREF OUT: 0xFFFFC5F1:loc_FFFFC5F1
  FFFFC5FB  6686              mov.l   #8, r6
loc_FFFFC5FD:
  ; XREF IN: 0xFFFFC605(Code_Near_Jump)
  FFFFC5FD  FD3871            movu.b  [r7+], r1
  FFFFC600  3980FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC603  6016              sub     #1, r6
  FFFFC605  21F8              bne.b   loc_FFFFC5FD  ; XREF OUT: 0xFFFFC5FD:loc_FFFFC5FD
  FFFFC607  754120            mov.l   #20h, r1 ; ' '
  FFFFC60A  3976FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC60D  754120            mov.l   #20h, r1 ; ' '
  FFFFC610  3970FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC613  754120            mov.l   #20h, r1 ; ' '
  FFFFC616  396AFC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC619  754120            mov.l   #20h, r1 ; ' '
  FFFFC61C  3964FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC61F  754120            mov.l   #20h, r1 ; ' '
  FFFFC622  395EFC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC625  754120            mov.l   #20h, r1 ; ' '
  FFFFC628  3958FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC62B  754120            mov.l   #20h, r1 ; ' '
  FFFFC62E  3952FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC631  754120            mov.l   #20h, r1 ; ' '
  FFFFC634  394CFC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC637  754120            mov.l   #20h, r1 ; ' '
  FFFFC63A  3946FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC63D  754120            mov.l   #20h, r1 ; ' '
  FFFFC640  3940FC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC643  754120            mov.l   #20h, r1 ; ' '
  FFFFC646  393AFC            bsr.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFFFC649  754120            mov.l   #20h, r1 ; ' '
  FFFFC64C  6F68              popm    r6-r8
  FFFFC64E  3832FC            bra.w   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
