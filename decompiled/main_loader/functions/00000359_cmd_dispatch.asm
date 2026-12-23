; ============================================================================
; Function: cmd_dispatch
; Address:  0x00000359 - 0x0000040C (size=179 bytes, chunks=1)
; Callers (1):
;   <- 0x000002F0 (loader_main) [Code_Near_Call]
; Callees (4):
;   -> 0x00000597 (flash_program_and_verify) [Code_Near_Call]
;   -> 0x00000320 (sci_send_byte) [Code_Near_Call]
;   -> 0x0000040C (verify_flash_page) [Code_Near_Call]
;   -> 0x00000341 (delay_ms) [Code_Near_Call]
; ============================================================================

cmd_dispatch:
  ; XREF IN: 0x000002F0(Code_Near_Call)
  00000359  7EA6              push.l  r6
  0000035B  5815              movu.b  [r1], r5
  0000035D  EF46              mov.l   r4, r6
  0000035F  6105              cmp     #0, r5
  00000361  2111              bne.b   loc_372  ; XREF OUT: 0x00000372:loc_372
  00000363  76020501          cmp     #105h, r2
  00000367  215C              bne.b   loc_3C3  ; XREF OUT: 0x000003C3:loc_3C3
  00000369  392E02            bsr.w   flash_program_and_verify  ; XREF OUT: 0x00000597:flash_program_and_verify
  0000036C  6101              cmp     #0, r1
  0000036E  204B              beq.b   loc_3B9  ; XREF OUT: 0x000003B9:loc_3B9
  00000370  2E4D              bra.b   loc_3BD  ; XREF OUT: 0x000003BD:loc_3BD
loc_372:
  ; XREF IN: 0x00000361(Code_Near_Jump)
  00000372  6115              cmp     #1, r5
  00000374  2133              bne.b   loc_3A7  ; XREF OUT: 0x000003A7:loc_3A7
  00000376  6142              cmp     #4, r2
  00000378  3B9100            bne.w   loc_409  ; XREF OUT: 0x00000409:loc_409
  0000037B  6604              mov.l   #0, r4
  0000037D  FB3E0000F0        mov.l   #FLASH_ROM_READ_BASE, r3  ; XREF OUT: 0xFFF00000:FLASH_ROM_READ_BASE
  00000382  FB2E000010        mov.l   #100000h, r2
loc_387:
  ; XREF IN: 0x0000038E(Code_Near_Jump)
  00000387  FD3835            movu.b  [r3+], r5
  0000038A  4B54              add     r5, r4
  0000038C  6012              sub     #1, r2
  0000038E  21F9              bne.b   loc_387  ; XREF OUT: 0x00000387:loc_387
  00000390  B01D              movu.b  1[r1], r5
  00000392  5F44              movu.w  r4, r4
  00000394  6C85              shll    #8, r5
  00000396  491502            add     2[r1], r5
  00000399  7541FA            mov.l   #-6, r1
  0000039C  4745              cmp     r4, r5
  0000039E  1C                bne.s   loc_3A2  ; XREF OUT: 0x000003A2:loc_3A2
  0000039F  7541FB            mov.l   #-5, r1
loc_3A2:
  ; XREF IN: 0x0000039E(Code_Near_Jump)
  000003A2  397EFF            bsr.w   sci_send_byte  ; XREF OUT: 0x00000320:sci_send_byte
  000003A5  2E2B              bra.b   loc_3D0  ; XREF OUT: 0x000003D0:loc_3D0
loc_3A7:
  ; XREF IN: 0x00000374(Code_Near_Jump)
  000003A7  6185              cmp     #8, r5
  000003A9  212D              bne.b   loc_3D6  ; XREF OUT: 0x000003D6:loc_3D6
  000003AB  76020501          cmp     #105h, r2
  000003AF  2114              bne.b   loc_3C3  ; XREF OUT: 0x000003C3:loc_3C3
  000003B1  EF32              mov.l   r3, r2
  000003B3  395900            bsr.w   verify_flash_page  ; XREF OUT: 0x0000040C:verify_flash_page
  000003B6  6101              cmp     #0, r1
  000003B8  1D                bne.s   loc_3BD  ; XREF OUT: 0x000003BD:loc_3BD
loc_3B9:
  ; XREF IN: 0x0000036E(Code_Near_Jump)
  000003B9  7541FB            mov.l   #-5, r1
  000003BC  0C                bra.s   loc_3C0  ; XREF OUT: 0x000003C0:loc_3C0
loc_3BD:
  ; XREF IN: 0x00000370(Code_Near_Jump), 0x000003B8(Code_Near_Jump)
  000003BD  7541FA            mov.l   #-6, r1
loc_3C0:
  ; XREF IN: 0x000003BC(Code_Near_Jump)
  000003C0  3960FF            bsr.w   sci_send_byte  ; XREF OUT: 0x00000320:sci_send_byte
loc_3C3:
  ; XREF IN: 0x00000367(Code_Near_Jump), 0x000003AF(Code_Near_Jump)
  000003C3  5865              movu.b  [r6], r5
  000003C5  6215              add     #1, r5
  000003C7  C365              mov.b   r5, [r6]
  000003C9  5B55              movu.b  r5, r5
  000003CB  755514            cmp     #14h, r5
  000003CE  293B              blt.b   loc_409  ; XREF OUT: 0x00000409:loc_409
loc_3D0:
  ; XREF IN: 0x000003A5(Code_Near_Jump)
  000003D0  F86400            mov.b   #0, [r6]
  000003D3  3F6601            rtsd    #4, r6-r6
loc_3D6:
  ; XREF IN: 0x000003A9(Code_Near_Jump)
  000003D6  61F5              cmp     #0Fh, r5
  000003D8  2131              bne.b   loc_409  ; XREF OUT: 0x00000409:loc_409
  000003DA  6132              cmp     #3, r2
  000003DC  212D              bne.b   loc_409  ; XREF OUT: 0x00000409:loc_409
  000003DE  B01D              movu.b  1[r1], r5
  000003E0  6105              cmp     #0, r5
  000003E2  200C              beq.b   loc_3EE  ; XREF OUT: 0x000003EE:loc_3EE
  000003E4  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  000003E9  FA54614200        mov.b   #0, 4261h[r5]
loc_3EE:
  ; XREF IN: 0x000003E2(Code_Near_Jump)
  000003EE  FB1AD007          mov.l   #7D0h, r1
  000003F2  394FFF            bsr.w   delay_ms  ; XREF OUT: 0x00000341:delay_ms
  000003F5  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  000003FA  F859FF5A          mov.w   #5AFFh, [r5]
  000003FE  F859FFA5          mov.w   #-5A01h, [r5]
  00000402  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_407:
  ; XREF IN: 0x00000407(Code_Near_Jump)
  00000407  2E00              bra.b   loc_407  ; XREF OUT: 0x00000407:loc_407
loc_409:
  ; XREF IN: 0x00000378(Code_Near_Jump), 0x000003CE(Code_Near_Jump), 0x000003D8(Code_Near_Jump), 0x000003DC(Code_Near_Jump)
  00000409  3F6601            rtsd    #4, r6-r6
