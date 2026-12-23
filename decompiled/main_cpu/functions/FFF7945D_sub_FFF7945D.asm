; ============================================================================
; Function: sub_FFF7945D
; Address:  0xFFF7945D - 0xFFF7949F (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7583E (sub_FFF7572D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7804D (sub_FFF7804D) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF7945D:
  ; XREF IN: 0xFFF7583E(Code_Near_Call)
  FFF7945D  6E68              pushm   r6-r8
  FFF7945F  6040              sub     #4, sp
  FFF79461  EF28              mov.l   r2, r8
  FFF79463  39EAEB            bsr.w   sub_FFF7804D  ; XREF OUT: 0xFFF7804D:sub_FFF7804D
  FFF79466  711700            add     #0, r1, r7
  FFF79469  202F              beq.b   loc_FFF79498  ; XREF OUT: 0xFFF79498:loc_FFF79498
  FFF7946B  A975              mov.l   10h[r7], r5
  FFF7946D  EF02              mov.l   sp, r2
  FFF7946F  EC54              mov.l   [r5], r4
  FFF79471  EF71              mov.l   r7, r1
  FFF79473  7F14              jsr     r4
  FFF79475  711600            add     #0, r1, r6
  FFF79478  2115              bne.b   loc_FFF7948D  ; XREF OUT: 0xFFF7948D:loc_FFF7948D
  FFF7947A  A975              mov.l   10h[r7], r5
  FFF7947C  EC01              mov.l   4+var_4[sp], r1
  FFF7947E  AAD4              mov.l   28h[r5], r4
  FFF79480  EF82              mov.l   r8, r2
  FFF79482  7F14              jsr     r4
  FFF79484  EF16              mov.l   r1, r6
  FFF79486  EC01              mov.l   4+var_4[sp], r1
  FFF79488  6622              mov.l   #2, r2
  FFF7948A  399EE1            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF7948D:
  ; XREF IN: 0xFFF79478(Code_Near_Jump)
  FFF7948D  A8F5              mov.l   8[r7], r5
  FFF7948F  EF61              mov.l   r6, r1
  FFF79491  6015              sub     #1, r5
  FFF79493  A0F5              mov.l   r5, 8[r7]
  FFF79495  3F6804            rtsd    #10h, r6-r8
loc_FFF79498:
  ; XREF IN: 0xFFF79469(Code_Near_Jump)
  FFF79498  FB1AFDB9          mov.l   #-4603h, r1
  FFF7949C  3F6804            rtsd    #10h, r6-r8
