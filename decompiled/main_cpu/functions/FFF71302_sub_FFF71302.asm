; ============================================================================
; Function: sub_FFF71302
; Address:  0xFFF71302 - 0xFFF71349 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7181B (sub_FFF71742) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF70973 (sub_FFF70973) [Code_Near_Call]
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71302:
  ; XREF IN: 0xFFF7181B(Code_Near_Call)
  FFF71302  6E67              pushm   r6-r7
  FFF71304  FB42EA880000      mov.l   #byte_88EA, r4  ; XREF OUT: 0x000088EA:byte_88EA
  FFF7130A  5B11              movu.b  r1, r1
  FFF7130C  FED145            movu.w  [r1, r4], r5
  FFF7130F  754680            mov.l   #-80h, r6
  FFF71312  4F52              mul     r5, r2
  FFF71314  EF27              mov.l   r2, r7
loc_FFF71316:
  ; XREF IN: 0xFFF71332(Code_Near_Jump)
  FFF71316  EF71              mov.l   r7, r1
  FFF71318  055BF6FF          bsr.a   sub_FFF70973  ; XREF OUT: 0xFFF70973:sub_FFF70973
  FFF7131C  6614              mov.l   #1, r4
  FFF7131E  EF12              mov.l   r1, r2
  FFF71320  EF43              mov.l   r4, r3
  FFF71322  754151            mov.l   #51h, r1 ; 'Q'
  FFF71325  05C7F0FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF71329  6101              cmp     #0, r1
  FFF7132B  2819              bge.b   loc_FFF71344  ; XREF OUT: 0xFFF71344:loc_FFF71344
  FFF7132D  3937FE            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF71330  6016              sub     #1, r6
  FFF71332  21E4              bne.b   loc_FFF71316  ; XREF OUT: 0xFFF71316:loc_FFF71316
  FFF71334  FB12000043C0      mov.l   #-3FBD0000h, r1
  FFF7133A  050BEFFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF7133E  FB16FE            mov.l   #-2, r1
  FFF71341  3F6702            rtsd    #8, r6-r7
loc_FFF71344:
  ; XREF IN: 0xFFF7132B(Code_Near_Jump)
  FFF71344  6601              mov.l   #0, r1
  FFF71346  3F6702            rtsd    #8, r6-r7
