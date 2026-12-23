; ============================================================================
; Function: sub_FFF0B1DC
; Address:  0xFFF0B1DC - 0xFFF0B216 (size=58 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF075B0 (sub_FFF075B0) [Code_Near_Call]
;   -> 0xFFF06BB6 (sub_FFF06BB6) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF0AB3C (sub_FFF0AB3C) [Code_Near_Call]
; ============================================================================

sub_FFF0B1DC:
  ; XREF IN: 0xFFF7DB08(Data_Offset)
  FFF0B1DC  7EA6              push.l  r6
  FFF0B1DE  7100D8            add     #-28h, sp, sp
  FFF0B1E1  EF16              mov.l   r1, r6
  FFF0B1E3  FB12C3890000      mov.l   #byte_89C3, r1  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B1E9  B09D              movu.b  3[r1], r5
  FFF0B1EB  EF0F              mov.l   sp, r15
  FFF0B1ED  FD2065            mov.b   r5, [r6+]
  FFF0B1F0  C11604            mov.b   4[r1], [r6]
  FFF0B1F3  6231              add     #3, r1
  FFF0B1F5  39BBC3            bsr.w   sub_FFF075B0  ; XREF OUT: 0xFFF075B0:sub_FFF075B0
  FFF0B1F8  B082              movu.b  28h+var_26[sp], r2
  FFF0B1FA  B009              movu.b  28h+var_27[sp], r1
  FFF0B1FC  05BAB9FF          bsr.a   sub_FFF06BB6  ; XREF OUT: 0xFFF06BB6:sub_FFF06BB6
  FFF0B200  710204            add     #28h+var_24, sp, r2
  FFF0B203  754324            mov.l   #24h, r3 ; '$'
  FFF0B206  05A8C300          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0B20A  710204            add     #28h+var_24, sp, r2
  FFF0B20D  716101            add     #1, r6, r1
  FFF0B210  392CF9            bsr.w   sub_FFF0AB3C  ; XREF OUT: 0xFFF0AB3C:sub_FFF0AB3C
  FFF0B213  3F660B            rtsd    #2Ch, r6-r6
