; ============================================================================
; Function: fcu_wait_ready
; Address:  0x00000480 - 0x000004F9 (size=121 bytes, chunks=1)
; Callers (3):
;   <- 0x000004FE (fcu_enter_read_mode) [Code_Near_Call]
;   <- 0x0000053A (fcu_enter_pe_mode) [Code_Near_Jump]
;   <- 0x0000058B (fcu_program_256b) [Code_Near_Call]
; Callees (1):
;   -> 0x00000460 (fcu_reset) [Code_Near_Call]
; ============================================================================

fcu_wait_ready:
  ; XREF IN: 0x000004FE(Code_Near_Call), 0x0000053A(Code_Near_Jump), 0x0000058B(Code_Near_Call)
  00000480  7EA6              push.l  r6
  00000482  6603              mov.l   #0, r3
  00000484  FB6E88C208        mov.l   #FLASH_FMODR, r6  ; XREF OUT: 0x0008C288:FLASH_FMODR
  00000489  6101              cmp     #0, r1
  0000048B  2016              beq.b   loc_4A1  ; XREF OUT: 0x000004A1:loc_4A1
loc_48D:
  ; XREF IN: 0x00000498(Code_Near_Jump)
  0000048D  7365283D77        add     #773D28h, r6, r5
  00000492  F457              btst    #7, [r5].b
  00000494  210D              bne.b   loc_4A1  ; XREF OUT: 0x000004A1:loc_4A1
  00000496  6011              sub     #1, r1
  00000498  21F5              bne.b   loc_48D  ; XREF OUT: 0x0000048D:loc_48D
  0000049A  39C6FF            bsr.w   fcu_reset  ; XREF OUT: 0x00000460:fcu_reset
  0000049D  6623              mov.l   #2, r3
  0000049F  2E48              bra.b   loc_4E7  ; XREF OUT: 0x000004E7:loc_4E7
loc_4A1:
  ; XREF IN: 0x0000048B(Code_Near_Jump), 0x00000494(Code_Near_Jump)
  000004A1  FB6E88C208        mov.l   #FLASH_FMODR, r6  ; XREF OUT: 0x0008C288:FLASH_FMODR
  000004A6  7365283D77        add     #773D28h, r6, r5
  000004AB  F456              btst    #6, [r5].b
  000004AD  2113              bne.b   loc_4C0  ; XREF OUT: 0x000004C0:loc_4C0
  000004AF  7365283D77        add     #773D28h, r6, r5
  000004B4  F455              btst    #5, [r5].b
  000004B6  1A                bne.s   loc_4C0  ; XREF OUT: 0x000004C0:loc_4C0
  000004B7  7365283D77        add     #773D28h, r6, r5
  000004BC  F454              btst    #4, [r5].b
  000004BE  2029              beq.b   loc_4E7  ; XREF OUT: 0x000004E7:loc_4E7
loc_4C0:
  ; XREF IN: 0x000004AD(Code_Near_Jump), 0x000004B6(Code_Near_Jump)
  000004C0  7365283D77        add     #773D28h, r6, r5
  000004C5  F456              btst    #6, [r5].b
  000004C7  2015              beq.b   loc_4DC  ; XREF OUT: 0x000004DC:loc_4DC
  000004C9  7364880177        add     #770188h, r6, r4
  000004CE  5845              movu.b  [r4], r5
  000004D0  755510            cmp     #10h, r5
  000004D3  11                beq.s   loc_4DC  ; XREF OUT: 0x000004DC:loc_4DC
  000004D4  7365880177        add     #770188h, r6, r5
  000004D9  F85410            mov.b   #10h, [r5]
loc_4DC:
  ; XREF IN: 0x000004C7(Code_Near_Jump), 0x000004D3(Code_Near_Jump)
  000004DC  FB520000F000      mov.l   #FLASH_PE_CMD_BASE, r5  ; XREF OUT: 0x00F00000:FLASH_PE_CMD_BASE
  000004E2  F85450            mov.b   #50h, [r5] ; 'P'
  000004E5  6613              mov.l   #1, r3
loc_4E7:
  ; XREF IN: 0x0000049F(Code_Near_Jump), 0x000004BE(Code_Near_Jump)
  000004E7  7365293D77        add     #773D29h, r6, r5
  000004EC  F457              btst    #7, [r5].b
  000004EE  16                beq.s   loc_4F4  ; XREF OUT: 0x000004F4:loc_4F4
  000004EF  3971FF            bsr.w   fcu_reset  ; XREF OUT: 0x00000460:fcu_reset
  000004F2  6623              mov.l   #2, r3
loc_4F4:
  ; XREF IN: 0x000004EE(Code_Near_Jump)
  000004F4  EF31              mov.l   r3, r1
  000004F6  3F6601            rtsd    #4, r6-r6
