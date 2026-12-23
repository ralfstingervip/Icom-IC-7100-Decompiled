; ============================================================================
; Function: sub_4462
; Address:  0x00004462 - 0x000044AE (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0x00004C18 (sub_4BFC) [Code_Near_Call]
;   <- 0x0000561A (sub_54BE) [Code_Near_Call]
; ============================================================================

sub_4462:
  ; XREF IN: 0x00004C18(Code_Near_Call), 0x0000561A(Code_Near_Call)
  00004462  01106DF2          stm.l   er2-er3, @-sp
  00004466  0F83              mov.l   er0, er3
  00004468  01006B210000622C  mov.l   @dword_622C:32, er1  ; XREF OUT: 0x0000622C:dword_622C
  00004470  1F90              cmp.l   er1, er0
  00004472  4504              bcs     loc_4478:8  ; XREF OUT: 0x00004478:loc_4478
  00004474  FA08              mov.b   #8, r2l
  00004476  402E              bra     loc_44A6:8  ; XREF OUT: 0x000044A6:loc_44A6
loc_4478:
  ; XREF IN: 0x00004472(Code_Near_Jump)
  00004478  7A00000061F0      mov.l   #0x61F0, er0
  0000447E  0B90              adds    #4, er0
  00004480  18AA              sub.b   r2l, r2l
  00004482  01006B210000620C  mov.l   @dword_620C:32, er1  ; XREF OUT: 0x0000620C:dword_620C
  0000448A  1F93              cmp.l   er1, er3
  0000448C  4508              bcs     loc_4496:8  ; XREF OUT: 0x00004496:loc_4496
  0000448E  7A1000000020      add.l   #0x20, er0 ; ' '
  00004494  FA04              mov.b   #4, r2l
loc_4496:
  ; XREF IN: 0x0000448C(Code_Near_Jump), 0x000044A4(Code_Near_Jump)
  00004496  01006901          mov.l   @er0, er1
  0000449A  1F93              cmp.l   er1, er3
  0000449C  4508              bcs     loc_44A6:8  ; XREF OUT: 0x000044A6:loc_44A6
  0000449E  0B90              adds    #4, er0
  000044A0  0B90              adds    #4, er0
  000044A2  0A0A              inc.b   r2l
  000044A4  40F0              bra     loc_4496:8  ; XREF OUT: 0x00004496:loc_4496
loc_44A6:
  ; XREF IN: 0x00004476(Code_Near_Jump), 0x0000449C(Code_Near_Jump)
  000044A6  0CA8              mov.b   r2l, r0l
  000044A8  01106D73          ldm.l   @sp+, er2-er3
  000044AC  5470              rts
