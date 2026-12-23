; ============================================================================
; Function: sub_FFF39A1B
; Address:  0xFFF39A1B - 0xFFF39A5F (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF398E6 (isr_vec_128) [Code_Near_Call]
; ============================================================================

sub_FFF39A1B:
  ; XREF IN: 0xFFF398E6(Code_Near_Call)
  FFF39A1B  DF1F              mov.w   r1, r15
  FFF39A1D  71F500            add     #0, r15, r5
  FFF39A20  2806              bge.b   loc_FFF39A26  ; XREF OUT: 0xFFF39A26:loc_FFF39A26
  FFF39A22  5F55              movu.w  r5, r5
  FFF39A24  7E15              neg     r5
loc_FFF39A26:
  ; XREF IN: 0xFFF39A20(Code_Near_Jump)
  FFF39A26  FB1215D90000      mov.l   #byte_D915, r1  ; XREF OUT: 0x0000D915:byte_D915
  FFF39A2C  5814              movu.b  [r1], r4
  FFF39A2E  FB22CE350000      mov.l   #byte_35CE, r2  ; XREF OUT: 0x000035CE:byte_35CE
  FFF39A34  EF43              mov.l   r4, r3
  FFF39A36  FE1425            mov.w   r5, [r4, r2]
  FFF39A39  6104              cmp     #0, r4
  FFF39A3B  1B                bne.s   loc_FFF39A3E  ; XREF OUT: 0xFFF39A3E:loc_FFF39A3E
  FFF39A3C  6683              mov.l   #8, r3
loc_FFF39A3E:
  ; XREF IN: 0xFFF39A3B(Code_Near_Jump)
  FFF39A3E  6013              sub     #1, r3
  FFF39A40  C313              mov.b   r3, [r1]
  FFF39A42  6683              mov.l   #8, r3
  FFF39A44  6615              mov.l   #1, r5
loc_FFF39A46:
  ; XREF IN: 0xFFF39A50(Code_Near_Jump)
  FFF39A46  FD3924            movu.w  [r2+], r4
  FFF39A49  5F55              movu.w  r5, r5
  FFF39A4B  FC1345            max     r4, r5
  FFF39A4E  6013              sub     #1, r3
  FFF39A50  21F6              bne.b   loc_FFF39A46  ; XREF OUT: 0xFFF39A46:loc_FFF39A46
  FFF39A52  EFF1              mov.l   r15, r1
  FFF39A54  751164            mul     #64h, r1 ; 'd'
  FFF39A57  5F55              movu.w  r5, r5
  FFF39A59  FC2351            div     r5, r1
  FFF39A5C  CF11              mov.b   r1, r1
  FFF39A5E  02                rts
