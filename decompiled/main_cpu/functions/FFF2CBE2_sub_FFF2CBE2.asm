; ============================================================================
; Function: sub_FFF2CBE2
; Address:  0xFFF2CBE2 - 0xFFF2CC2E (size=76 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF09871 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF098D8 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2C462 (sub_FFF2C44B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF39626 (sub_FFF39626) [Code_Near_Call]
; ============================================================================

sub_FFF2CBE2:
  ; XREF IN: 0xFFF09871(Code_Near_Call), 0xFFF098D8(Code_Near_Call), 0xFFF2C462(Code_Near_Call)
  FFF2CBE2  6E67              pushm   r6-r7
  FFF2CBE4  6080              sub     #8, sp
  FFF2CBE6  EF16              mov.l   r1, r6
  FFF2CBE8  EF01              mov.l   sp, r1
  FFF2CBEA  5F66              movu.w  r6, r6
  FFF2CBEC  EF27              mov.l   r2, r7
  FFF2CBEE  05ECC900          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF2CBF2  75567B            cmp     #7Bh, r6 ; '{'
  FFF2CBF5  1E                bne.s   loc_FFF2CBFB  ; XREF OUT: 0xFFF2CBFB:loc_FFF2CBFB
  FFF2CBF6  6601              mov.l   #0, r1
  FFF2CBF8  6642              mov.l   #4, r2
  FFF2CBFA  0D                bra.s   loc_FFF2CBFF  ; XREF OUT: 0xFFF2CBFF:loc_FFF2CBFF
loc_FFF2CBFB:
  ; XREF IN: 0xFFF2CBF5(Code_Near_Jump)
  FFF2CBFB  6641              mov.l   #4, r1
  FFF2CBFD  6672              mov.l   #7, r2
loc_FFF2CBFF:
  ; XREF IN: 0xFFF2CBFA(Code_Near_Jump)
  FFF2CBFF  66AF              mov.l   #0Ah, r15
  FFF2CC01  2E1C              bra.b   loc_FFF2CC1D  ; XREF OUT: 0xFFF2CC1D:loc_FFF2CC1D
loc_FFF2CC03:
  ; XREF IN: 0xFFF2CC21(Code_Near_Jump)
  FFF2CC03  FEC174            movu.b  [r1, r7], r4
  FFF2CC06  EF45              mov.l   r4, r5
  FFF2CC08  EF43              mov.l   r4, r3
  FFF2CC0A  FC23F5            div     r15, r5
  FFF2CC0D  FC23F3            div     r15, r3
  FFF2CC10  4FF5              mul     r15, r5
  FFF2CC12  6C43              shll    #4, r3
  FFF2CC14  4354              sub     r5, r4
  FFF2CC16  4B43              add     r4, r3
  FFF2CC18  FE0103            mov.b   r3, [r1, sp]
  FFF2CC1B  6211              add     #1, r1
loc_FFF2CC1D:
  ; XREF IN: 0xFFF2CC01(Code_Near_Jump)
  FFF2CC1D  5B11              movu.b  r1, r1
  FFF2CC1F  4721              cmp     r2, r1
  FFF2CC21  29E2              blt.b   loc_FFF2CC03  ; XREF OUT: 0xFFF2CC03:loc_FFF2CC03
  FFF2CC23  EF01              mov.l   sp, r1
  FFF2CC25  6602              mov.l   #0, r2
  FFF2CC27  05FFC900          bsr.a   sub_FFF39626  ; XREF OUT: 0xFFF39626:sub_FFF39626
  FFF2CC2B  3F6704            rtsd    #10h, r6-r7
