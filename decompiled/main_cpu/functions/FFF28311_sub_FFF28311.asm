; ============================================================================
; Function: sub_FFF28311
; Address:  0xFFF28311 - 0xFFF28351 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF283DA (sub_FFF283D4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9E94A: 'IF DSP: .  -'
;   0xFFF9E957: '0123456789ABCDEF'
; ============================================================================

sub_FFF28311:
  ; XREF IN: 0xFFF283DA(Code_Near_Call)
  FFF28311  7EA6              push.l  r6
  FFF28313  7100F0            add     #-10h, sp, sp
  FFF28316  EF16              mov.l   r1, r6
  FFF28318  FB224AE9F9FF      mov.l   #aIfDsp, r2; "IF DSP: .  -"  ; XREF OUT: 0xFFF9E94A:aIfDsp
  FFF2831E  EF01              mov.l   sp, r1
  FFF28320  05E727FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF28324  FB326C040000      mov.l   #byte_46C, r3  ; XREF OUT: 0x0000046C:byte_46C
  FFF2832A  5835              movu.b  [r3], r5
  FFF2832C  FB4257E9F9FF      mov.l   #a0123456789abcd_1, r4; "0123456789ABCDEF"  ; XREF OUT: 0xFFF9E957:a0123456789abcd_1
  FFF28332  64F5              and     #0Fh, r5
  FFF28334  4B54              add     r5, r4
  FFF28336  C5300107          mov.b   1[r3], 10h+var_9[sp]
  FFF2833A  C5300209          mov.b   2[r3], 10h+var_7[sp]
  FFF2833E  C530030A          mov.b   3[r3], 10h+var_6[sp]
  FFF28342  C4400C            mov.b   [r4], 10h+var_4[sp]
  FFF28345  EF02              mov.l   sp, r2
  FFF28347  66D3              mov.l   #0Dh, r3
  FFF28349  EF61              mov.l   r6, r1
  FFF2834B  39CCFE            bsr.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
  FFF2834E  3F6605            rtsd    #14h, r6-r6
