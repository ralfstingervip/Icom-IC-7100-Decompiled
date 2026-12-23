; ============================================================================
; Function: sub_FFF062B6
; Address:  0xFFF062B6 - 0xFFF063A0 (size=234 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF06413 (sub_FFF063A0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFFFC280 (sub_FFFFC280) [Code_Near_Call]
;   -> 0xFFF45F85 (sub_FFF45F85) [Code_Near_Call]
;   -> 0xFFFFC134 (boot_delay_ms) [Code_Near_Call]
; ============================================================================

sub_FFF062B6:
  ; XREF IN: 0xFFF06413(Code_Near_Call)
  FFF062B6  6E68              pushm   r6-r8
  FFF062B8  7100EC            add     #-14h, sp, sp
  FFF062BB  EF48              mov.l   r4, r8
  FFF062BD  A08C              mov.l   r4, 14h+var_8[sp]
  FFF062BF  5814              movu.b  [r1], r4
  FFF062C1  5F25              movu.w  r2, r5
  FFF062C3  6606              mov.l   #0, r6
  FFF062C5  EF37              mov.l   r3, r7
  FFF062C7  A083              mov.l   r3, 14h+var_C[sp]
  FFF062C9  A00A              mov.l   r2, 14h+var_10[sp]
  FFF062CB  EF1F              mov.l   r1, r15
  FFF062CD  E301              mov.l   r1, 14h+var_14[sp]
  FFF062CF  9085              mov.w   r5, 14h+var_10[sp]
  FFF062D1  8406              mov.b   r6, 14h+var_4[sp]
  FFF062D3  6104              cmp     #0, r4
  FFF062D5  216B              bne.b   loc_FFF06340  ; XREF OUT: 0xFFF06340:loc_FFF06340
  FFF062D7  76050501          cmp     #105h, r5
  FFF062DB  3BC000            bne.w   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
  FFF062DE  71F304            add     #4, r15, r3
  FFF062E1  72F20401          add     #104h, r15, r2
  FFF062E5  0A                bra.s   loc_FFF062EF  ; XREF OUT: 0xFFF062EF:loc_FFF062EF
loc_FFF062E6:
  ; XREF IN: 0xFFF062F1(Code_Near_Jump)
  FFF062E6  5C75              movu.w  [r7], r5
  FFF062E8  FD3834            movu.b  [r3+], r4
  FFF062EB  4B45              add     r4, r5
  FFF062ED  D375              mov.w   r5, [r7]
loc_FFF062EF:
  ; XREF IN: 0xFFF062E5(Code_Near_Jump)
  FFF062EF  4723              cmp     r2, r3
  FFF062F1  23F5              bltu.b  loc_FFF062E6  ; XREF OUT: 0xFFF062E6:loc_FFF062E6
  FFF062F3  AA0C              mov.l   14h+arg_0[sp], r4
  FFF062F5  5845              movu.b  [r4], r5
  FFF062F7  6105              cmp     #0, r5
  FFF062F9  2023              beq.b   loc_FFF0631C  ; XREF OUT: 0xFFF0631C:loc_FFF0631C
  FFF062FB  5C75              movu.w  [r7], r5
  FFF062FD  06C485            cmp     [r8].uw, r5
  FFF06300  200C              beq.b   loc_FFF0630C  ; XREF OUT: 0xFFF0630C:loc_FFF0630C
  FFF06302  7541FA            mov.l   #-6, r1
  FFF06305  057B5F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06309  6616              mov.l   #1, r6
  FFF0630B  08                bra.s   loc_FFF06313  ; XREF OUT: 0xFFF06313:loc_FFF06313
loc_FFF0630C:
  ; XREF IN: 0xFFF06300(Code_Near_Jump)
  FFF0630C  7541FB            mov.l   #-5, r1
  FFF0630F  05715F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
loc_FFF06313:
  ; XREF IN: 0xFFF0630B(Code_Near_Jump)
  FFF06313  EC0F              mov.l   14h+var_14[sp], r15
  FFF06315  F9F2404D4F4349    mov.l   #49434F4Dh, 100h[r15]
loc_FFF0631C:
  ; XREF IN: 0xFFF062F9(Code_Near_Jump)
  FFF0631C  6106              cmp     #0, r6
  FFF0631E  217D              bne.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
  FFF06320  EFF1              mov.l   r15, r1
  FFF06322  0563FC03          bsr.a   sub_FFF45F85  ; XREF OUT: 0xFFF45F85:sub_FFF45F85
  FFF06326  6101              cmp     #0, r1
  FFF06328  210D              bne.b   loc_FFF06335  ; XREF OUT: 0xFFF06335:loc_FFF06335
  FFF0632A  7541FB            mov.l   #-5, r1
  FFF0632D  05535F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF06331  6606              mov.l   #0, r6
  FFF06333  2E68              bra.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
loc_FFF06335:
  ; XREF IN: 0xFFF06328(Code_Near_Jump)
  FFF06335  7541FA            mov.l   #-6, r1
  FFF06338  05485F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0633C  6616              mov.l   #1, r6
  FFF0633E  2E5D              bra.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
loc_FFF06340:
  ; XREF IN: 0xFFF062D5(Code_Near_Jump)
  FFF06340  6114              cmp     #1, r4
  FFF06342  211E              bne.b   loc_FFF06360  ; XREF OUT: 0xFFF06360:loc_FFF06360
  FFF06344  6145              cmp     #4, r5
  FFF06346  2155              bne.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
  FFF06348  59F501            movu.b  1[r15], r5
  FFF0634B  AA0C              mov.l   14h+arg_0[sp], r4
  FFF0634D  6C85              shll    #8, r5
  FFF0634F  49F502            add     2[r15], r5
  FFF06352  D385              mov.w   r5, [r8]
  FFF06354  F84401            mov.b   #1, [r4]
  FFF06357  7541FB            mov.l   #-5, r1
  FFF0635A  05265F0F          bsr.a   sub_FFFFC280  ; XREF OUT: 0xFFFFC280:sub_FFFFC280
  FFF0635E  2E3D              bra.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
loc_FFF06360:
  ; XREF IN: 0xFFF06342(Code_Near_Jump)
  FFF06360  61F4              cmp     #0Fh, r4
  FFF06362  2139              bne.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
  FFF06364  6135              cmp     #3, r5
  FFF06366  2135              bne.b   loc_FFF0639B  ; XREF OUT: 0xFFF0639B:loc_FFF0639B
  FFF06368  59F501            movu.b  1[r15], r5
  FFF0636B  6105              cmp     #0, r5
  FFF0636D  11                beq.s   loc_FFF06376  ; XREF OUT: 0xFFF06376:loc_FFF06376
  FFF0636E  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  FFF06373  3C5100            mov.b   #0, 1[r5]
loc_FFF06376:
  ; XREF IN: 0xFFF0636D(Code_Near_Jump)
  FFF06376  FB1AD007          mov.l   #7D0h, r1
  FFF0637A  05BA5D0F          bsr.a   boot_delay_ms  ; XREF OUT: 0xFFFFC134:boot_delay_ms
  FFF0637E  7FB8              clrpsw  i
loc_FFF06380:
  ; XREF IN: 0xFFF06385(Code_Near_Jump)
  FFF06380  FD6A05            mvfc    psw, r5
  FFF06383  7D05              btst    #10h, r5
  FFF06385  21FB              bne.b   loc_FFF06380  ; XREF OUT: 0xFFF06380:loc_FFF06380
  FFF06387  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF0638C  F859FFA5          mov.w   #-5A01h, [r5]
  FFF06390  F859FE5A          mov.w   #5AFEh, [r5]
  FFF06394  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF06399:
  ; XREF IN: 0xFFF06399(Code_Near_Jump)
  FFF06399  2E00              bra.b   loc_FFF06399  ; XREF OUT: 0xFFF06399:loc_FFF06399
loc_FFF0639B:
  ; XREF IN: 0xFFF062DB(Code_Near_Jump), 0xFFF0631E(Code_Near_Jump), 0xFFF06333(Code_Near_Jump), 0xFFF0633E(Code_Near_Jump), 0xFFF06346(Code_Near_Jump), 0xFFF0635E(Code_Near_Jump), 0xFFF06362(Code_Near_Jump), 0xFFF06366(Code_Near_Jump)
  FFF0639B  EF61              mov.l   r6, r1
  FFF0639D  3F6808            rtsd    #20h, r6-r8
