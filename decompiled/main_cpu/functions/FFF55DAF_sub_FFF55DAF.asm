; ============================================================================
; Function: sub_FFF55DAF
; Address:  0xFFF55DAF - 0xFFF55E08 (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5525E (sub_FFF55246) [Code_Near_Call]
;   <- 0xFFF552DF (sub_FFF552C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5CBFC (sub_FFF5CBFC) [Code_Near_Call]
;   -> 0xFFF5850B (sub_FFF5850B) [Code_Near_Call]
; ============================================================================

sub_FFF55DAF:
  ; XREF IN: 0xFFF5525E(Code_Near_Call), 0xFFF552DF(Code_Near_Call)
  FFF55DAF  6E68              pushm   r6-r8
  FFF55DB1  7100D8            add     #-28h, sp, sp
  FFF55DB4  EF28              mov.l   r2, r8
  FFF55DB6  EF37              mov.l   r3, r7
  FFF55DB8  EF12              mov.l   r1, r2
  FFF55DBA  EF01              mov.l   sp, r1
  FFF55DBC  75431F            mov.l   #1Fh, r3
  FFF55DBF  EF46              mov.l   r4, r6
  FFF55DC1  7F8F              smovf
  FFF55DC3  710120            add     #28h+var_8, sp, r1
  FFF55DC6  710208            add     #28h+var_20, sp, r2
  FFF55DC9  6633              mov.l   #3, r3
  FFF55DCB  7F8F              smovf
  FFF55DCD  710123            add     #28h+var_5, sp, r1
  FFF55DD0  71020B            add     #28h+var_1D, sp, r2
  FFF55DD3  6633              mov.l   #3, r3
  FFF55DD5  7F8F              smovf
  FFF55DD7  FB5238C30000      mov.l   #byte_C338, r5  ; XREF OUT: 0x0000C338:byte_C338
  FFF55DDD  DC55              mov.w   [r5], r5
  FFF55DDF  7E15              neg     r5
  FFF55DE1  6355              mul     #5, r5
  FFF55DE3  6040              sub     #4, sp
  FFF55DE5  D305              mov.w   r5, 2Ch+var_2C[sp]
  FFF55DE7  710427            add     #2Ch+var_5, sp, r4
  FFF55DEA  710324            add     #2Ch+var_8, sp, r3
  FFF55DED  71020F            add     #2Ch+var_1D, sp, r2
  FFF55DF0  71010C            add     #2Ch+var_20, sp, r1
  FFF55DF3  05096E00          bsr.a   sub_FFF5CBFC  ; XREF OUT: 0xFFF5CBFC:sub_FFF5CBFC
  FFF55DF7  6240              add     #4, sp
  FFF55DF9  EF01              mov.l   sp, r1
  FFF55DFB  5B82              movu.b  r8, r2
  FFF55DFD  5B73              movu.b  r7, r3
  FFF55DFF  5B64              movu.b  r6, r4
  FFF55E01  050A2700          bsr.a   sub_FFF5850B  ; XREF OUT: 0xFFF5850B:sub_FFF5850B
  FFF55E05  3F680D            rtsd    #34h, r6-r8
