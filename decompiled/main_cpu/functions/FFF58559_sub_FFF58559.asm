; ============================================================================
; Function: sub_FFF58559
; Address:  0xFFF58559 - 0xFFF58574 (size=47 bytes, chunks=2)
; Callers (12):
;   <- 0xFFF4FB6A (sub_FFF4FB5A) [Code_Near_Jump]
;   <- 0xFFF4FB7E (sub_FFF4FE07) [Code_Near_Jump]
;   <- 0xFFF4FB9E (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FBBC (sub_FFF4FE07) [Code_Near_Jump]
;   <- 0xFFF4FC04 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FC1A (sub_FFF4FE07) [Code_Near_Jump]
;   <- 0xFFF4FCA3 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FCDD (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FD36 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FD78 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FDD8 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FE03 (sub_FFF4FE07) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF57C99 (sub_FFF57C99) [Code_Near_Call]
;   -> 0xFFF57CB4 (sub_FFF584E1) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF58559..0xFFF58574 ---
sub_FFF58559:
  ; XREF IN: 0xFFF4FB6A(Code_Near_Jump), 0xFFF4FB7E(Code_Near_Jump), 0xFFF4FB9E(Code_Near_Call), 0xFFF4FBBC(Code_Near_Jump), 0xFFF4FC04(Code_Near_Call), 0xFFF4FC1A(Code_Near_Jump), 0xFFF4FCA3(Code_Near_Call), 0xFFF4FCDD(Code_Near_Call), ... (+4)
  FFF58559  6E67              pushm   r6-r7
  FFF5855B  EF27              mov.l   r2, r7
  FFF5855D  EF16              mov.l   r1, r6
  FFF5855F  393AF7            bsr.w   sub_FFF57C99  ; XREF OUT: 0xFFF57C99:sub_FFF57C99
  FFF58562  F8140B            mov.b   #0Bh, [r1]
  FFF58565  8116              mov.b   r6, 4[r1]
  FFF58567  6251              add     #5, r1
  FFF58569  6683              mov.l   #8, r3
  FFF5856B  EF72              mov.l   r7, r2
  FFF5856D  7F8F              smovf
  FFF5856F  6F67              popm    r6-r7
  FFF58571  3843F7            bra.w   loc_FFF57CB4  ; XREF OUT: 0xFFF57CB4:loc_FFF57CB4
; --- Chunk 0xFFF57CB4..0xFFF57CC8 ---
loc_FFF57CB4:
  ; XREF IN: 0xFFF582C8(Code_Near_Jump), 0xFFF58325(Code_Near_Jump), 0xFFF5837E(Code_Near_Jump), 0xFFF58427(Code_Near_Jump), 0xFFF584DE(Code_Near_Jump), 0xFFF58508(Code_Near_Jump), 0xFFF58556(Code_Near_Jump), 0xFFF58571(Code_Near_Jump), ... (+2)
  FFF57CB4  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CBA  5851              movu.b  [r5], r1
  FFF57CBC  39D2FF            bsr.w   sub_FFF57C8E  ; XREF OUT: 0xFFF57C8E:sub_FFF57C8E
  FFF57CBF  FB527C120000      mov.l   #byte_127C, r5  ; XREF OUT: 0x0000127C:byte_127C
  FFF57CC5  C351              mov.b   r1, [r5]
  FFF57CC7  02                rts
