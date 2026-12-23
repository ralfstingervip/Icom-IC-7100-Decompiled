; ============================================================================
; Function: sub_FFF44327
; Address:  0xFFF44327 - 0xFFF44368 (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4437B (sub_FFF44368) [Code_Near_Call]
;   <- 0xFFF465F5 (sub_FFF4655C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
; ============================================================================

sub_FFF44327:
  ; XREF IN: 0xFFF4437B(Code_Near_Call), 0xFFF465F5(Code_Near_Call)
  FFF44327  7EA6              push.l  r6
  FFF44329  6080              sub     #8, sp
  FFF4432B  EF16              mov.l   r1, r6
  FFF4432D  EF01              mov.l   sp, r1
  FFF4432F  05AB52FF          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF44333  B085              movu.b  8+var_6[sp], r5
  FFF44335  C40002            mov.b   8+var_8[sp], 8+var_6[sp]
  FFF44338  C305              mov.b   r5, 8+var_8[sp]
  FFF4433A  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF44340  DC55              mov.w   [r5], r5
  FFF44342  7E15              neg     r5
  FFF44344  6355              mul     #5, r5
  FFF44346  6040              sub     #4, sp
  FFF44348  D305              mov.w   r5, 0Ch+var_C[sp]
  FFF4434A  710408            add     #0Ch+var_4, sp, r4
  FFF4434D  710304            add     #0Ch+var_8, sp, r3
  FFF44350  71622B            add     #2Bh, r6, r2 ; '+'
  FFF44353  716128            add     #28h, r6, r1 ; '('
  FFF44356  05A68801          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF4435A  6240              add     #4, sp
  FFF4435C  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF44362  E44609            mov.l   [r4], 24h[r6]
  FFF44365  3F6603            rtsd    #0Ch, r6-r6
