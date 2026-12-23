; ============================================================================
; Function: sub_FFF5C47A
; Address:  0xFFF5C47A - 0xFFF5C4C1 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5C59A (sub_FFF5C4C1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF5C47A:
  ; XREF IN: 0xFFF5C59A(Code_Near_Call)
  FFF5C47A  6E6A              pushm   r6-r10
  FFF5C47C  6607              mov.l   #0, r7
  FFF5C47E  EF79              mov.l   r7, r9
  FFF5C480  EF72              mov.l   r7, r2
  FFF5C482  754AFF            mov.l   #-1, r10
  FFF5C485  6688              mov.l   #8, r8
  FFF5C487  EF14              mov.l   r1, r4
loc_FFF5C489:
  ; XREF IN: 0xFFF5C497(Code_Near_Jump)
  FFF5C489  5845              movu.b  [r4], r5
  FFF5C48B  6105              cmp     #0, r5
  FFF5C48D  210C              bne.b   loc_FFF5C499  ; XREF OUT: 0xFFF5C499:loc_FFF5C499
  FFF5C48F  6217              add     #1, r7
  FFF5C491  5B77              movu.b  r7, r7
  FFF5C493  6214              add     #1, r4
  FFF5C495  61C7              cmp     #0Ch, r7
  FFF5C497  2BF2              ble.b   loc_FFF5C489  ; XREF OUT: 0xFFF5C489:loc_FFF5C489
loc_FFF5C499:
  ; XREF IN: 0xFFF5C48D(Code_Near_Jump)
  FFF5C499  61C7              cmp     #0Ch, r7
  FFF5C49B  2304              bltu.b  loc_FFF5C49F  ; XREF OUT: 0xFFF5C49F:loc_FFF5C49F
  FFF5C49D  6648              mov.l   #4, r8
loc_FFF5C49F:
  ; XREF IN: 0xFFF5C49B(Code_Near_Jump)
  FFF5C49F  FF2617            add     r1, r7, r6
loc_FFF5C4A2:
  ; XREF IN: 0xFFF5C4BA(Code_Near_Jump)
  FFF5C4A2  EF61              mov.l   r6, r1
  FFF5C4A4  05E5E5FB          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5C4A8  6101              cmp     #0, r1
  FFF5C4AA  10                beq.s   loc_FFF5C4B2  ; XREF OUT: 0xFFF5C4B2:loc_FFF5C4B2
  FFF5C4AB  FDC37A            shll    #3, r7, r10
  FFF5C4AE  4B9A              add     r9, r10
  FFF5C4B0  2E0C              bra.b   loc_FFF5C4BC  ; XREF OUT: 0xFFF5C4BC:loc_FFF5C4BC
loc_FFF5C4B2:
  ; XREF IN: 0xFFF5C4AA(Code_Near_Jump)
  FFF5C4B2  6219              add     #1, r9
  FFF5C4B4  5B99              movu.b  r9, r9
  FFF5C4B6  EF92              mov.l   r9, r2
  FFF5C4B8  4789              cmp     r8, r9
  FFF5C4BA  29E8              blt.b   loc_FFF5C4A2  ; XREF OUT: 0xFFF5C4A2:loc_FFF5C4A2
loc_FFF5C4BC:
  ; XREF IN: 0xFFF5C4B0(Code_Near_Jump)
  FFF5C4BC  5BA1              movu.b  r10, r1
  FFF5C4BE  3F6A05            rtsd    #14h, r6-r10
