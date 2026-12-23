; ============================================================================
; Function: fcu_program_256b
; Address:  0x0000053D - 0x00000597 (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0x000005BA (flash_program_and_verify) [Code_Near_Call]
; Callees (3):
;   -> 0x0000051E (fcu_enter_pe_mode) [Code_Near_Call]
;   -> 0x00000480 (fcu_wait_ready) [Code_Near_Call]
;   -> 0x000004F9 (fcu_enter_read_mode) [Code_Near_Call]
; ============================================================================

fcu_program_256b:
  ; XREF IN: 0x000005BA(Code_Near_Call)
  0000053D  6E67              pushm   r6-r7
  0000053F  6040              sub     #4, sp
  00000541  F80604            mov.l   #4, 4+var_4[sp]
  00000544  EF17              mov.l   r1, r7
  00000546  EF26              mov.l   r2, r6
  00000548  39D6FF            bsr.w   fcu_enter_pe_mode  ; XREF OUT: 0x0000051E:fcu_enter_pe_mode
  0000054B  6101              cmp     #0, r1
  0000054D  2147              bne.b   loc_594  ; XREF OUT: 0x00000594:loc_594
  0000054F  FB5E88C208        mov.l   #FLASH_FMODR, r5  ; XREF OUT: 0x0008C288:FLASH_FMODR
  00000554  3C5101            mov.b   #1, 1[r5]
  00000557  FB420000F000      mov.l   #FLASH_PE_CMD_BASE, r4  ; XREF OUT: 0x00F00000:FLASH_PE_CMD_BASE
  0000055D  73552C3D77        add     #773D2Ch, r5, r5
  00000562  F8590155          mov.w   #5501h, [r5]
  00000566  F844E8            mov.b   #-18h, [r4]
  00000569  F84480            mov.b   #-80h, [r4]
  0000056C  D076              mov.w   [r7], [r6]
  0000056E  2E0E              bra.b   loc_57C  ; XREF OUT: 0x0000057C:loc_57C
loc_570:
  ; XREF IN: 0x00000581(Code_Near_Jump)
  00000570  6226              add     #2, r6
  00000572  6227              add     #2, r7
  00000574  D076              mov.w   [r7], [r6]
  00000576  EC0E              mov.l   4+var_4[sp], r14
  00000578  621E              add     #1, r14
  0000057A  E30E              mov.l   r14, 4+var_4[sp]
loc_57C:
  ; XREF IN: 0x0000056E(Code_Near_Jump)
  0000057C  EC0E              mov.l   4+var_4[sp], r14
  0000057E  755E82            cmp     #-7Eh, r14
  00000581  25EF              bleu.b  loc_570  ; XREF OUT: 0x00000570:loc_570
  00000583  F844D0            mov.b   #-30h, [r4]
  00000586  FB1E9A5901        mov.l   #(byte_5EC+153AEh), r1  ; XREF OUT: 0x0001599A
  0000058B  39F5FE            bsr.w   fcu_wait_ready  ; XREF OUT: 0x00000480:fcu_wait_ready
  0000058E  6101              cmp     #0, r1
  00000590  1C                bne.s   loc_594  ; XREF OUT: 0x00000594:loc_594
  00000591  3968FF            bsr.w   fcu_enter_read_mode  ; XREF OUT: 0x000004F9:fcu_enter_read_mode
loc_594:
  ; XREF IN: 0x0000054D(Code_Near_Jump), 0x00000590(Code_Near_Jump)
  00000594  3F6703            rtsd    #0Ch, r6-r7
