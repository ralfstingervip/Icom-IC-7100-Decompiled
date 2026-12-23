; ============================================================================
; Function: sub_FFF2DF2D
; Address:  0xFFF2DF2D - 0xFFF2DF58 (size=43 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2E3BE (sub_FFF2E3BE) [Code_Near_Call]
;   <- 0xFFF2E41F (sub_FFF2E41D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2DE2F (sub_FFF2DE2F) [Code_Near_Call]
;   -> 0xFFF2DEE2 (sub_FFF2DEE2) [Code_Near_Call]
; ============================================================================

sub_FFF2DF2D:
  ; XREF IN: 0xFFF2E3BE(Code_Near_Call), 0xFFF2E41F(Code_Near_Call)
  FFF2DF2D  60C0              sub     #0Ch, sp
  FFF2DF2F  6601              mov.l   #0, r1
  FFF2DF31  EF03              mov.l   sp, r3
  FFF2DF33  710204            add     #0Ch+var_8, sp, r2
  FFF2DF36  39F9FE            bsr.w   sub_FFF2DE2F  ; XREF OUT: 0xFFF2DE2F:sub_FFF2DE2F
  FFF2DF39  5C04              movu.w  0Ch+var_C[sp], r4
  FFF2DF3B  755442            cmp     #42h, r4 ; 'B'
  FFF2DF3E  200C              beq.b   loc_FFF2DF4A  ; XREF OUT: 0xFFF2DF4A:loc_FFF2DF4A
  FFF2DF40  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2DF46  D5500502          mov.w   0Ah[r5], 0Ch+var_8[sp]
loc_FFF2DF4A:
  ; XREF IN: 0xFFF2DF3E(Code_Near_Jump)
  FFF2DF4A  B881              movu.w  0Ch+var_8[sp], r1
  FFF2DF4C  710208            add     #0Ch+var_4, sp, r2
  FFF2DF4F  6603              mov.l   #0, r3
  FFF2DF51  3991FF            bsr.w   sub_FFF2DEE2  ; XREF OUT: 0xFFF2DEE2:sub_FFF2DEE2
  FFF2DF54  B901              movu.w  0Ch+var_4[sp], r1
  FFF2DF56  6703              rtsd    #3
