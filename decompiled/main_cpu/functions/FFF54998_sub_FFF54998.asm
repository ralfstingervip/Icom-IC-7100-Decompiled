; ============================================================================
; Function: sub_FFF54998
; Address:  0xFFF54998 - 0xFFF549D4 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54629 (sub_FFF545C5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF56523 (sub_FFF56523) [Code_Near_Call]
;   -> 0xFFF54DE3 (sub_FFF54DE3) [Code_Near_Call]
;   -> 0xFFF54DEE (sub_FFF54DEE) [Code_Near_Call]
;   -> 0xFFF5B00E (sub_FFF5B00E) [Code_Near_Call]
; ============================================================================

sub_FFF54998:
  ; XREF IN: 0xFFF54629(Code_Near_Call)
  FFF54998  7EA6              push.l  r6
  FFF5499A  7100E0            add     #-20h, sp, sp
  FFF5499D  5B16              movu.b  r1, r6
  FFF5499F  6603              mov.l   #0, r3
  FFF549A1  EF02              mov.l   sp, r2
  FFF549A3  710104            add     #20h+var_1C, sp, r1
  FFF549A6  057D1B00          bsr.a   sub_FFF56523  ; XREF OUT: 0xFFF56523:sub_FFF56523
  FFF549AA  710108            add     #20h+var_18, sp, r1
  FFF549AD  EF62              mov.l   r6, r2
  FFF549AF  393404            bsr.w   sub_FFF54DE3  ; XREF OUT: 0xFFF54DE3:sub_FFF54DE3
  FFF549B2  710114            add     #20h+var_C, sp, r1
  FFF549B5  EF62              mov.l   r6, r2
  FFF549B7  393704            bsr.w   sub_FFF54DEE  ; XREF OUT: 0xFFF54DEE:sub_FFF54DEE
  FFF549BA  5802              movu.b  20h+var_20[sp], r2
  FFF549BC  B101              movu.b  20h+var_1C[sp], r1
  FFF549BE  710414            add     #20h+var_C, sp, r4
  FFF549C1  710308            add     #20h+var_18, sp, r3
  FFF549C4  054A6600          bsr.a   sub_FFF5B00E  ; XREF OUT: 0xFFF5B00E:sub_FFF5B00E
  FFF549C8  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF549CE  C74126            mov.b   r1, 26h[r4]
  FFF549D1  3F6609            rtsd    #24h, r6-r6
