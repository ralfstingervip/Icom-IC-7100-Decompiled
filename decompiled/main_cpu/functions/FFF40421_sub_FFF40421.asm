; ============================================================================
; Function: sub_FFF40421
; Address:  0xFFF40421 - 0xFFF40486 (size=101 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0606C (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF1B7A0 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF404FB (sub_FFF404FB) [Code_Near_Call]
; ============================================================================

sub_FFF40421:
  ; XREF IN: 0xFFF0606C(Code_Near_Call), 0xFFF1B7A0(Code_Near_Call)
  FFF40421  39DA00            bsr.w   sub_FFF404FB  ; XREF OUT: 0xFFF404FB:sub_FFF404FB
  FFF40424  FB4E008108        mov.l   #byte_88100, r4  ; XREF OUT: 0x00088100:byte_88100
  FFF40429  6605              mov.l   #0, r5
  FFF4042B  F944400A          mov.b   #0Ah, 40h[r4]
  FFF4042F  C74541            mov.b   r5, 41h[r4]
  FFF40432  C74542            mov.b   r5, 42h[r4]
  FFF40435  C74543            mov.b   r5, 43h[r4]
  FFF40438  F944444F          mov.b   #4Fh, 44h[r4] ; 'O'
  FFF4043C  D74523            mov.w   r5, 46h[r4]
  FFF4043F  5D4523            movu.w  46h[r4], r5
  FFF40442  6215              add     #1, r5
  FFF40444  D74524            mov.w   r5, 48h[r4]
  FFF40447  5D4523            movu.w  46h[r4], r5
  FFF4044A  6215              add     #1, r5
  FFF4044C  D74525            mov.w   r5, 4Ah[r4]
  FFF4044F  5D4523            movu.w  46h[r4], r5
  FFF40452  6215              add     #1, r5
  FFF40454  D74526            mov.w   r5, 4Ch[r4]
  FFF40457  5D4523            movu.w  46h[r4], r5
  FFF4045A  6215              add     #1, r5
  FFF4045C  D74527            mov.w   r5, 4Eh[r4]
  FFF4045F  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF40464  F14B01            bclr    #3, 1[r4].b
  FFF40467  F1587A            bclr    #0, 7Ah[r5].b
  FFF4046A  F1587B            bclr    #0, 7Bh[r5].b
  FFF4046D  F1587C            bclr    #0, 7Ch[r5].b
  FFF40470  F1587D            bclr    #0, 7Dh[r5].b
  FFF40473  F25A0F02          bclr    #2, 20Fh[r5].b
  FFF40477  F25B0F02          bclr    #3, 20Fh[r5].b
  FFF4047B  F25C0F02          bclr    #4, 20Fh[r5].b
  FFF4047F  F25D0F02          bclr    #5, 20Fh[r5].b
  FFF40483  F043              bset    #3, [r4].b
  FFF40485  02                rts
