; ============================================================================
; Function: sub_FFF0F3EF
; Address:  0xFFF0F3EF - 0xFFF0F487 (size=152 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F4C3 (sub_FFF0F487) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1B2D9 (sub_FFF1B2D9) [Code_Near_Call]
;   -> 0xFFF1B2D1 (sub_FFF1B2D1) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
; ============================================================================

sub_FFF0F3EF:
  ; XREF IN: 0xFFF0F4C3(Code_Near_Call)
  FFF0F3EF  7EA6              push.l  r6
  FFF0F3F1  7100EC            add     #-14h, sp, sp
  FFF0F3F4  F80400            mov.b   #0, 14h+var_14[sp]
  FFF0F3F7  F90201BFB50000    mov.l   #byte_B5BF, 14h+var_10[sp]  ; XREF OUT: 0x0000B5BF:byte_B5BF
  FFF0F3FE  F90202E7B10000    mov.l   #byte_B1E7, 14h+var_C[sp]  ; XREF OUT: 0x0000B1E7:byte_B1E7
  FFF0F405  7FB8              clrpsw  i
loc_FFF0F407:
  ; XREF IN: 0xFFF0F40C(Code_Near_Jump)
  FFF0F407  FD6A05            mvfc    psw, r5
  FFF0F40A  7D05              btst    #10h, r5
  FFF0F40C  21FB              bne.b   loc_FFF0F407  ; XREF OUT: 0xFFF0F407:loc_FFF0F407
  FFF0F40E  A809              mov.l   14h+var_10[sp], r1
  FFF0F410  05C9BE00          bsr.a   sub_FFF1B2D9  ; XREF OUT: 0xFFF1B2D9:sub_FFF1B2D9
  FFF0F414  9181              mov.w   r1, 14h+var_8[sp]
  FFF0F416  7FA8              setpsw  i
  FFF0F418  A881              mov.l   14h+var_C[sp], r1
  FFF0F41A  05BFBE00          bsr.a   sub_FFF1B2D9  ; XREF OUT: 0xFFF1B2D9:sub_FFF1B2D9
  FFF0F41E  B982              movu.w  14h+var_8[sp], r2
  FFF0F420  EF16              mov.l   r1, r6
  FFF0F422  4712              cmp     r1, r2
  FFF0F424  205E              beq.b   loc_FFF0F482  ; XREF OUT: 0xFFF0F482:loc_FFF0F482
  FFF0F426  A881              mov.l   14h+var_C[sp], r1
  FFF0F428  05A9BE00          bsr.a   sub_FFF1B2D1  ; XREF OUT: 0xFFF1B2D1:sub_FFF1B2D1
  FFF0F42C  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF0F432  5845              movu.b  [r4], r5
  FFF0F434  6105              cmp     #0, r5
  FFF0F436  1D                bne.s   loc_FFF0F43B  ; XREF OUT: 0xFFF0F43B:loc_FFF0F43B
  FFF0F437  054F4F01          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
loc_FFF0F43B:
  ; XREF IN: 0xFFF0F436(Code_Near_Jump)
  FFF0F43B  B982              movu.w  14h+var_8[sp], r2
  FFF0F43D  4362              sub     r6, r2
  FFF0F43F  DF25              mov.w   r2, r5
  FFF0F441  6105              cmp     #0, r5
  FFF0F443  290C              blt.b   loc_FFF0F44F  ; XREF OUT: 0xFFF0F44F:loc_FFF0F44F
  FFF0F445  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0F44B  F057              bset    #7, [r5].b
  FFF0F44D  2E0E              bra.b   loc_FFF0F45B  ; XREF OUT: 0xFFF0F45B:loc_FFF0F45B
loc_FFF0F44F:
  ; XREF IN: 0xFFF0F443(Code_Near_Jump)
  FFF0F44F  5F22              movu.w  r2, r2
  FFF0F451  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0F457  7E12              neg     r2
  FFF0F459  F05F              bclr    #7, [r5].b
loc_FFF0F45B:
  ; XREF IN: 0xFFF0F44D(Code_Near_Jump)
  FFF0F45B  5F22              movu.w  r2, r2
  FFF0F45D  7552FF            cmp     #-1, r2
  FFF0F460  2505              bleu.b  loc_FFF0F465  ; XREF OUT: 0xFFF0F465:loc_FFF0F465
  FFF0F462  7542FF            mov.l   #-1, r2
loc_FFF0F465:
  ; XREF IN: 0xFFF0F460(Code_Near_Jump)
  FFF0F465  FB52598D0000      mov.l   #byte_8D59, r5  ; XREF OUT: 0x00008D59:byte_8D59
  FFF0F46B  C352              mov.b   r2, [r5]
  FFF0F46D  A80D              mov.l   14h+var_10[sp], r5
  FFF0F46F  FB425A8D0000      mov.l   #byte_8D5A, r4  ; XREF OUT: 0x00008D5A:byte_8D5A
  FFF0F475  B0D5              movu.b  2[r5], r5
  FFF0F477  F80401            mov.b   #1, 14h+var_14[sp]
  FFF0F47A  8405              mov.b   r5, 14h+var_4[sp]
  FFF0F47C  FD745501          min     #1, r5
  FFF0F480  C345              mov.b   r5, [r4]
loc_FFF0F482:
  ; XREF IN: 0xFFF0F424(Code_Near_Jump)
  FFF0F482  5801              movu.b  14h+var_14[sp], r1
  FFF0F484  3F6606            rtsd    #18h, r6-r6
