; ============================================================================
; Function: sub_FFF0CFC1
; Address:  0xFFF0CFC1 - 0xFFF0D035 (size=116 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF0CAED (sub_FFF0CAC9) [Code_Near_Call]
;   <- 0xFFF0CB8D (sub_FFF0CAC9) [Code_Near_Call]
;   <- 0xFFF0CC2D (sub_FFF0CAC9) [Code_Near_Call]
;   <- 0xFFF0CCDA (sub_FFF0CAC9) [Code_Near_Call]
;   <- 0xFFF0CD8C (sub_FFF0CD6B) [Code_Near_Call]
;   <- 0xFFF0CE5F (sub_FFF0CD6B) [Code_Near_Call]
;   <- 0xFFF0CF23 (sub_FFF0CD6B) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0D035 (sub_FFF0D035) [Code_Near_Call]
;   -> 0xFFF0D0C4 (sub_FFF0D0C4) [Code_Near_Call]
;   -> 0xFFF0D0C7 (sub_FFF0D0C7) [Code_Near_Call]
;   -> 0xFFF0D2C4 (sub_FFF0D2C4) [Code_Near_Call]
;   -> 0xFFF0D2E8 (sub_FFF0D2E8) [Code_Near_Call]
;   -> 0xFFF0D2FD (sub_FFF0D2FD) [Code_Near_Call]
; ============================================================================

sub_FFF0CFC1:
  ; XREF IN: 0xFFF0CAED(Code_Near_Call), 0xFFF0CB8D(Code_Near_Call), 0xFFF0CC2D(Code_Near_Call), 0xFFF0CCDA(Code_Near_Call), 0xFFF0CD8C(Code_Near_Call), 0xFFF0CE5F(Code_Near_Call), 0xFFF0CF23(Code_Near_Call)
  FFF0CFC1  FB521D8B0000      mov.l   #byte_8B1D, r5  ; XREF OUT: 0x00008B1D:byte_8B1D
  FFF0CFC7  7544FE            mov.l   #-2, r4
  FFF0CFCA  FD2054            mov.b   r4, [r5+]
  FFF0CFCD  FD2054            mov.b   r4, [r5+]
  FFF0CFD0  FB2274030000      mov.l   #byte_374, r2  ; XREF OUT: 0x00000374:byte_374
  FFF0CFD6  B32C              movu.b  0Dh[r2], r4
  FFF0CFD8  FD2054            mov.b   r4, [r5+]
  FFF0CFDB  7544EE            mov.l   #-12h, r4
  FFF0CFDE  FD2054            mov.b   r4, [r5+]
  FFF0CFE1  B3A4              movu.b  0Eh[r2], r4
  FFF0CFE3  FD2054            mov.b   r4, [r5+]
  FFF0CFE6  B3A4              movu.b  0Eh[r2], r4
  FFF0CFE8  7554E1            cmp     #-1Fh, r4
  FFF0CFEB  201D              beq.b   loc_FFF0D008  ; XREF OUT: 0xFFF0D008:loc_FFF0D008
  FFF0CFED  7554E3            cmp     #-1Dh, r4
  FFF0CFF0  201F              beq.b   loc_FFF0D00F  ; XREF OUT: 0xFFF0D00F:loc_FFF0D00F
  FFF0CFF2  7554E4            cmp     #-1Ch, r4
  FFF0CFF5  2021              beq.b   loc_FFF0D016  ; XREF OUT: 0xFFF0D016:loc_FFF0D016
  FFF0CFF7  7554E5            cmp     #-1Bh, r4
  FFF0CFFA  2023              beq.b   loc_FFF0D01D  ; XREF OUT: 0xFFF0D01D:loc_FFF0D01D
  FFF0CFFC  7554E6            cmp     #-1Ah, r4
  FFF0CFFF  2025              beq.b   loc_FFF0D024  ; XREF OUT: 0xFFF0D024:loc_FFF0D024
  FFF0D001  7554E8            cmp     #-18h, r4
  FFF0D004  2026              beq.b   loc_FFF0D02A  ; XREF OUT: 0xFFF0D02A:loc_FFF0D02A
  FFF0D006  2E2B              bra.b   loc_FFF0D031  ; XREF OUT: 0xFFF0D031:loc_FFF0D031
loc_FFF0D008:
  ; XREF IN: 0xFFF0CFEB(Code_Near_Jump)
  FFF0D008  EF51              mov.l   r5, r1
  FFF0D00A  392B00            bsr.w   sub_FFF0D035  ; XREF OUT: 0xFFF0D035:sub_FFF0D035
  FFF0D00D  2E22              bra.b   loc_FFF0D02F  ; XREF OUT: 0xFFF0D02F:loc_FFF0D02F
loc_FFF0D00F:
  ; XREF IN: 0xFFF0CFF0(Code_Near_Jump)
  FFF0D00F  EF51              mov.l   r5, r1
  FFF0D011  39B300            bsr.w   sub_FFF0D0C4  ; XREF OUT: 0xFFF0D0C4:sub_FFF0D0C4
  FFF0D014  2E1B              bra.b   loc_FFF0D02F  ; XREF OUT: 0xFFF0D02F:loc_FFF0D02F
loc_FFF0D016:
  ; XREF IN: 0xFFF0CFF5(Code_Near_Jump)
  FFF0D016  EF51              mov.l   r5, r1
  FFF0D018  39AF00            bsr.w   sub_FFF0D0C7  ; XREF OUT: 0xFFF0D0C7:sub_FFF0D0C7
  FFF0D01B  2E14              bra.b   loc_FFF0D02F  ; XREF OUT: 0xFFF0D02F:loc_FFF0D02F
loc_FFF0D01D:
  ; XREF IN: 0xFFF0CFFA(Code_Near_Jump)
  FFF0D01D  EF51              mov.l   r5, r1
  FFF0D01F  39A502            bsr.w   sub_FFF0D2C4  ; XREF OUT: 0xFFF0D2C4:sub_FFF0D2C4
  FFF0D022  2E0D              bra.b   loc_FFF0D02F  ; XREF OUT: 0xFFF0D02F:loc_FFF0D02F
loc_FFF0D024:
  ; XREF IN: 0xFFF0CFFF(Code_Near_Jump)
  FFF0D024  EF51              mov.l   r5, r1
  FFF0D026  39C202            bsr.w   sub_FFF0D2E8  ; XREF OUT: 0xFFF0D2E8:sub_FFF0D2E8
  FFF0D029  0E                bra.s   loc_FFF0D02F  ; XREF OUT: 0xFFF0D02F:loc_FFF0D02F
loc_FFF0D02A:
  ; XREF IN: 0xFFF0D004(Code_Near_Jump)
  FFF0D02A  EF51              mov.l   r5, r1
  FFF0D02C  39D102            bsr.w   sub_FFF0D2FD  ; XREF OUT: 0xFFF0D2FD:sub_FFF0D2FD
loc_FFF0D02F:
  ; XREF IN: 0xFFF0D00D(Code_Near_Jump), 0xFFF0D014(Code_Near_Jump), 0xFFF0D01B(Code_Near_Jump), 0xFFF0D022(Code_Near_Jump), 0xFFF0D029(Code_Near_Jump)
  FFF0D02F  EF15              mov.l   r1, r5
loc_FFF0D031:
  ; XREF IN: 0xFFF0D006(Code_Near_Jump)
  FFF0D031  F854FD            mov.b   #-3, [r5]
  FFF0D034  02                rts
